Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D2F606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 21:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tMN6gtoE;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ZpLFtruI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FZ6LpJKKOvURb8txQZDo7WBjT4xedU3z8mlouKlmnqM=; b=tMN6gtoEgd3uAr9GjX2TLpK5Y9
	a9+WoOEwIEa7sWH4228c1ViHTkpzaeC38s9QxKgRTNd9cHXE2SWuvR4gRVRAIVvg8oJnJat5zE2ia
	NxaFmU7HfQK49K8TELJjDkW53HcizLcEDUrHbFxd0MbpC+1IHrk8fTHsb1SjJn00I6D/eqcqPXGuw
	eqFsB1Tu/zO/uRIuDbqxYPOqEW9wlfKw0JdoarV6joQ+L0Avxsf/Bpom6n1jVmV1ue3rTWJ6Llib0
	gGJHI97zDel8VFDKGqW0TM0aiwkRXCvmHa/TcTh2dePtJxO1/fiHWQ3HCplD0aOFzbPaZc3654ZRC
	OwzRppQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xefr0-00000003hXg-1zYw;
	Fri, 18 Dec 2026 21:51:06 +0000
Received: from mail-ej2-x04.google.com ([2a00:1450:4864:34::4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xefqx-00000003hX6-0mxO
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 21:51:05 +0000
Received: by mail-ej2-x04.google.com with SMTP id a640c23a62f3a-c56c71256a6so50054866b.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 13:51:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797630661; cv=none;
        d=google.com; s=arc-20260327;
        b=fUMF9uftpLGfFV7g+pllnEwmKMrkN8Jq+aCWhGPbhiTgjNX5rRUURfBurKMYFjffrG
         WBRFE9rwli6RhqfQv+68k9jX98Pbzg0dcDIzlD5dlCqeTsLGCLVk0P6UuQiNrx/2rUQm
         +Oioee3KqwMd2ef6BqrXNOryWPB9HwRw0tfhP904n0qb+AmJ8jQEal3QYhr5Pt+CdEyF
         oNlrP9xeibJ70FnZGekn3b82PzHyEDjMcJo2Vx6rkY/p2K45xEazmT4pJ+hHg4dgUWBE
         3Q/UniePLFnhhgme2Dfs0eTpsmAvTYE8BpHPusLGQGuRJJMj//6iB7y/XX7Q9q9t96ku
         Ax5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=FZ6LpJKKOvURb8txQZDo7WBjT4xedU3z8mlouKlmnqM=;
        fh=Tc8CFVNCtlS/rRHRnnA3TGFwBDzZ9buhlCYPzd0TFbQ=;
        b=OpO07HHEkEVHxNT6GsIroITzRxmlzBU4LOHmU9HVYYx6RpnMnnee5dQT0g7ds8JV8G
         pZgj+h7dOIp6tYlW/wwUsGCpuIKqBPQdncwfsyJpxA+vc7dtxmte6UPfSNwv1vP4pYwH
         OWpw5UlPl799sB8ee5QCbkA3etwng/3uXd/VA531qQIpywokAo8ciZDhdKKSfyYohdUy
         gXj1wzxw/jYFRdE2QbWINA18q2CYs1R/W0Cbby7WBMPlI61Mh/VmXy7jwhSlS6YkralY
         vQTcSj5aYBFs1qF6hVxBk8P3GOpgvjHuNh8AMG04KdjXJAe8t9+j2l5FRMnUJua7Y2k2
         OTFA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797630661; x=1798235461; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FZ6LpJKKOvURb8txQZDo7WBjT4xedU3z8mlouKlmnqM=;
        b=ZpLFtruIMSIt9BQtDzm68/rFsJ0kLlCWym4ukHulxj3DLzGNb+c/lABGErXi9CNYQ9
         Yesfl1L8U2Qd8fExrMUJWtdsCNQsuzCMLeiVZbOg80VKzZRSbQFPlyB3Hs6qBssr5H29
         cqW3+XvSQ4haPM1v6m2g5EJ6uV4zqan0HKSIU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630661; x=1798235461;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FZ6LpJKKOvURb8txQZDo7WBjT4xedU3z8mlouKlmnqM=;
        b=i5UuMz9t3sveWxiOwoBh4Dyvgz+RVkGTQPVjMEhQkw0g5cG+Qo+hSNjyKQ7rPg00pi
         gXFBzSjrUr3zfMhmieNc/5gVDz3ugFnGxpHvStRXqC6v10LvUj0XJnSNbMMU35zr6KGU
         KISXkSfX/hq0ndFbConEc8yJOU5sGU2GDx/biN5MuLtt8mUorrxmep4gzKiJNlvI1/o9
         yGv3BjkuXkYwKs9v2JasIPFS8K3ofxIR9WJ5hh6ZI75R3W7iX/shh1YVgLcLxzCI5Cuv
         7w3LdZssIlOGgeNxLjO2zRW1wXajS7kp5YgCt090D3/o+WsOOSzMdUpdAriAm7cFwXg/
         7lMg==
X-Forwarded-Encrypted: i=1; AL+hErEBvSpEZ7HQoxdfooWOSKvwUMbjqqsGhKI6iDltwilts2R4B6uNYLqXukvUMLshzu+/GKckJgMQMT0AwRQjXYA6@lists.infradead.org
X-Gm-Message-State: AB4q+uHlWL/74JSJlNAJke0m/OxKiW2qIzvdf4yKpQ1eKL90RJCtvn1l
	61uJrfrXPiVd3gQ1HV9v2E/SAhU7Ux3iMApZ0TkiXPT6mvJv28T+A8l3e+RG3lxqCRYL4nD+Pyk
	vOVexP1MD3R58Fk88hyS7tqXDjhQJGZ3CcGfPZ/WG
X-Gm-Gg: AZFdTZdc6C7WJC1OtnSkVIdZnW+xRDAsrctldtQBjQlIvIClRIQXS90ImHOgNX6vMVr
	igrsTDaY07FhakZkuorrvJpZ6NwusYjh+gwCsZw3yaGHMfCap3ArGUw9zIB2eqMmVIA8/o9Jg8/
	6hfk8IShx5MzKKKN0GsZvMfkD+xW6QsWHtGZZCc70mggUTZRmLnI7d8NEzd+w5ZO/LmP2Ai1cJl
	fX91Lok084Spb6SZZtEyvCkVShsvXODlBaYKBCgs5tiYs/I2tCLi3CdVqJ3o6AcNPFrq7WrBdXr
	wdhZ0kdSRFh664SnFrketgy/25ePjYYV8aXoeSsoOxqOqPkTBLjX7nbLn6AqxtqIx926bttcY58
	woeBiWgwLt5lvTY7HbuebVFe/dXjBw190VDi8xXqq1/8ZAB69gQS11SQmQihBSzw+pdnwLrLcr2
	h0qVLaJgO5YDghKtyNLXi51yqVV2gnwgKo1EA3Xg==
X-Received: by 2002:a17:907:519f:b0:c4d:28ba:f221 with SMTP id
 a640c23a62f3a-c56a374d79amr481636766b.42.1797630660932; Fri, 18 Dec 2026
 13:51:00 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 15:50:58 -0600
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:22 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.2.I5cd8aab4380bc4cfd302c4e4708af58c43370715@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.2.I5cd8aab4380bc4cfd302c4e4708af58c43370715@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Fri, 18 Dec 2026 15:50:58 -0600
X-Gm-Features: Aa3M54q3DV_jKi5-CgcnWQULi7ZUOnorToDPh007IHvPH032sxAVjHAE3IyfswI
Message-ID: <CAFLszTh4v9zSwuLivm+QKWADWH5YhUxpLZoZSOSknWpAimbYXw@mail.gmail.com>
Subject: Re: [RFC PATCH v2 2/5] kbuild: fit: Support selecting DTBs and config
 properties from a file
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Alice Ryhl <aliceryhl@google.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josh Poimboeuf <jpoimboe@kernel.org>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	Manuel Ebner <manuelebnerli@mailbox.org>, Marco Elver <elver@google.com>, 
	Mark Rutland <mark.rutland@arm.com>, Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
	"Peter Zijlstra (Intel)" <peterz@infradead.org>, Randy Dunlap <rdunlap@infradead.org>, Rong Xu <xur@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_135103_635805_E5ED5A92 
X-CRM114-Status: GOOD (  27.85  )
X-Spam-Score: -3.0 (---)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,T_PDS_OTHER_BAD_TLD autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Douglas,

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> kbuild: fit: Support selecting DTBs and config properties from a file
>
> Allow passing `FIT_CONFIG=<path>` on the make command line (relative to
> either `$(srctree)` or `arch/$(SRCARCH)/boot/dts/`) when building
> `image.fit` to select which DTBs are built and included in the FIT image
> and to optionally set properties or subnodes on each
> `/configurations/conf-N` node.
>
> The `.fitconfig` file uses standard INI syntax parsed by Python's
> `configparser` module:
> - `#` starts a comment.
> - Each `[<dtb-name>.dtb]` section header specifies a `.dtb` filename
>   (relative to the directory containing the `.fitconfig` file), starting
>   a new FIT configuration entry.
> - Optional `<prop> = <value>` lines inside a section set or override
>   properties on that `/configurations/conf-N` node, or on a child
>   subnode when `<subnode>/<prop> = <value>` is used (for example, adding
>   a `match-1` subnode with board/SoC matching properties per [1]).
>   Unquoted integer literals (such as `0x070406` or `123`) are written as
>   32-bit integer cells; all other values (including values enclosed in
> [...]
>
>  Documentation/kbuild/kbuild.rst |   7 +++
>  arch/arm64/Makefile             |   3 +-
>  scripts/Makefile.dtbs           |   9 ++++
>  scripts/Makefile.lib            |  25 +++++++++
>  scripts/make_fit.py             | 117 +++++++++++++++++++++++++++++++++++-----
>  5 files changed, 146 insertions(+), 15 deletions(-)

> diff --git a/Documentation/kbuild/kbuild.rst b/Documentation/kbuild/kbuild.rst
> @@ -376,3 +376,10 @@ FIT_DECOMPOSE_DTBS
> +FIT_CONFIG
> +----------
> +Path to a ``.fitconfig`` configuration file (relative to ``$(srctree)`` or
> +``arch/$(SRCARCH)/boot/dts/``) selecting which DTBs to build and include in
> +``image.fit`` and optionally setting properties or subnodes on each
> +``/configurations/conf-N`` node.

This doesn't describe the file format, which is only explained in the
commit message and the parse_config() docstring. People writing a
.fitconfig file will look in Documentation/ for it, so please can you
document the syntax here, or in a separate file referenced from here?
That means the section names, the 'key = value' lines, the
'subnode/prop' form and the integer/string rules.

> diff --git a/scripts/Makefile.dtbs b/scripts/Makefile.dtbs
> @@ -5,6 +5,15 @@ all-dtb := $(dtb-y) $(dtb-)
> +ifdef FIT_CONFIG_FILE
> +ifneq ($(filter arch/$(SRCARCH)/boot/dts%, $(obj)),)
> +dtb-y := $(filter $(all-dtb), \
> +	$(patsubst $(obj)/%, %, $(filter $(obj)/%, $(FIT_CONFIG_DTBS))))
> +endif
> +endif

Since all-dtb includes $(dtb-), this also builds DTBs for platforms
that are disabled in Kconfig. For example,
FIT_CONFIG=qcom/sc7180-trogdor.fitconfig with ARCH_QCOM=n puts the
trogdor DTBs in a FIT with a kernel which cannot boot them. Is that
intended?

Also, this filter silently drops a section name with a typo, so the
first sign of the mistake is a FileNotFoundError traceback from
make_fit.py. It would be worth having make_fit.py check that every DTB
in the config is present, with a clear message if one is missing.

> diff --git a/scripts/make_fit.py b/scripts/make_fit.py
> @@ -160,6 +177,49 @@ def write_ramdisk(fsw, data, args):
> +    if len(val) >= 2 and val.startswith('"') and val.endswith('"'):
> +        fsw.property_string(name, val[1:-1])
> +        return
> +    try:
> +        fsw.property_u32(name, int(val, 0))
> +    except ValueError:
> +        fsw.property_string(name, val)

The typing here is loose, and anything that doesn't match silently
becomes a string. The commit message says 'compatible' can be
overridden, but a stringlist such as this one starts and ends with a
double quote:

    compatible = "x,y", "x,z"

so it is written as the single string 'x,y", "x,z' instead. Also,
configparser does not strip inline comments by default, so
'match-1/board-id = 0x070406 # blazer' silently becomes a string
property rather than a u32. In the other direction, a value over 32
bits or a negative one gets past the ValueError check, and I believe
it then fails with a struct.error traceback.

It would be worth using dts syntax for the values instead, i.e. "a",
"b" for strings and <0x070406> for cells, and rejecting anything else.
That matches what people already write in the .dts files next to the
.fitconfig file, makes the typing explicit and allows multi-cell
values. What do you think?

> diff --git a/scripts/make_fit.py b/scripts/make_fit.py
> @@ -170,20 +230,35 @@ def finish_fit(fsw, entries, has_ramdisk=False):
> +                for pname, pval in props.items():
> +                    if '/' in pname:
> +                        subnode, subprop = pname.split('/', 1)
> +                        subnodes[subnode][subprop] = pval
> +                    else:
> +                        write_prop(fsw, pname, pval)
>                  fsw.property('fdt', bytes(''.join(f'fdt-{x}\x00' for x in files), "ascii"))
>                  fsw.property_string('kernel', 'kernel')

If the .fitconfig file sets 'fdt', 'kernel' or 'ramdisk', the property
is written twice in the same node, which makes the FIT invalid.
Similarly, 'a/b/c = 1' creates a subnode 'a' containing a property
called 'b/c'. Please can you reject these with a clear error?

Regards,
Simon

