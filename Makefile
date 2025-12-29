NATIVE_CC = gcc tcc
# clang is broken
WINDOWS_CC = x86_64-w64-mingw32-clang x86_64-w64-mingw32-gcc
PROJS = example
RULES = build run

define RULE
$(1)-$(2)-run:
	@echo ==== Compiling $(1) with $(2) ====
	SUFFIX=$(4) RUN=$(3) CC=$(2) $(MAKE) $(ARGS) -C $(PROJECT_DIR)$(1) run
endef

define ALL_RULE
$(1)-run: $(foreach cc, $(NATIVE_CC), \
		$(1)-$(cc)-run \
	) $(foreach cc, $(WINDOWS_CC), \
		$(1)-$(cc)-run \
	)
endef

$(foreach cc, $(NATIVE_CC), \
	$(foreach proj, $(PROJS), \
		$(eval $(call RULE,$(proj),$(cc),,)) \
	) \
)

$(foreach cc, $(WINDOWS_CC), \
	$(foreach proj, $(PROJS), \
		$(eval $(call RULE,$(proj),$(cc),wine,.exe)) \
	) \
)

$(foreach proj, $(PROJS), \
	$(eval $(call ALL_RULE,$(proj))) \
)
