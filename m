Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA66A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 15:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=micCxW1u;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oAp3W9f7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jysYzqCFYOomvSaWdT8vRNfUV1mxW30yfS8ln497Hj0=; b=micCxW1ufRbVyRADG11JJFdB4T
	qq8zRT3t8pPpYvlLBR/cPZIHEcFg5Ae5kBPVbeyV15kfy+V8VBWmvRu1ITSKqebwF2zUkXM9aKKuY
	0/pBPE23v0jDEmTVH9Al855wkKiGxs4FubmGt2dOycYUYmTgN0oz0LDv0GsKGDkZ/FaWQRTtHxyGr
	ec7MGQP4ThZ5K6KKJSPFwblIaMft3gwd8trjarwgu2rkFWDEcvaU6Vz3gkoJ48Nv+JtQugV7ZvRgz
	Ub4AUITeuHBxXJslzF+LmNmSkoFDzdzp4ZnyVgQo9RloSrEfUq5FTMdpdz5YGnNJ1aFt2oFi04pSA
	beutjyTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmBQ-0000000Bwyv-29Rf;
	Wed, 02 Dec 2026 15:23:48 +0000
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmBN-0000000Bwy4-43hV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 15:23:47 +0000
Received: by mail-yw1-x1136.google.com with SMTP id 00721157ae682-8b4d86f5328so89736297b3.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 07:23:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796225024; cv=none;
        d=google.com; s=arc-20260327;
        b=cc0hPR1oIXkPyVmlT5Y31h/6fEbTvSd3QFZrCn5Z1JbTJK/vTK2yiwVyJyDi3qz5lf
         vs8dC7VcQjjt8SMmaW0wjaqGS1il5xRm3OOZanvaw1G/7XdrOfxJL6GxI6j24MVyVEVF
         38opYWE+zpHqayAp0AuJoACDy5ltnNHy0nLw9jj1Mj3F47JRAoUjw/1y7YOV48WBTMmh
         a3JBRpDGCmAiYlmRoqTv8YaI4o3/+8ZqiM3vexvQMWo5kB/F2JINjBy9sWeA9UJmqDEs
         rMcQOhQZGk/tqHQ16pf94nfJbZbc+9uZ2isaAmyoKPivNtO+LwXw9lBEhUaAbhLAAh+T
         6Jtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jysYzqCFYOomvSaWdT8vRNfUV1mxW30yfS8ln497Hj0=;
        fh=qJxRsizMeC1Y9edze76LvTIC8PqZPqOBiNW+dQD1K54=;
        b=XegeMa8GL9NjZN108Qy5wj12m/3yJxKrAkZfOJlfzV06G/T5Be3CCOK9xCxKWfx0Qh
         cocLM3QywqXJhJbIp5hRbvJnGOFvWCry+U0IKv56H9W4JgbHbNlvxUMVmWHswzp9wOgN
         sL5gA86/NyEYcnLZbbIl3j/1z7RThfkflS4zw17k9d0nWiD5iPKqsYFAtvIotPF0mzld
         6Lv1rcmmQOvAbE/kFzOkwf3CtELNH0dJYisc7C6HvqsE0c3DijKfZ8TgnDcTw0X9zOSL
         feKzon4JSBF5sfGtyZWSGglcumgsZDLq5YDeOydewLZYjtsbcAMHA8UhU8Ui0F8kMVRb
         sgrQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796225024; x=1796829824; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jysYzqCFYOomvSaWdT8vRNfUV1mxW30yfS8ln497Hj0=;
        b=oAp3W9f7Mm9o0guf9nCl707CeZ+qrPSIlKLtKToWwZFPbh3pBSnqE+YOggj3EjEd2e
         H4eNOlq6C5uJo9K4XkR7JsNFUsFNEesVrTHO4tnFlBTM9Slb8N3mni1cmJeECz/M/n0E
         Qf/uCVIp6KQ8UeQdVynRV0yyf4vwijjRvMcDeFKU5TkKUv05IrsQtOCoWEgiIBP38D2D
         89/y7p+kbFWTKM5Gb4tFiF3Msiz4UmF6qaToRVHM14aa/dpPSws3qAX9eb/1XTs3laIk
         wsFLjPQBdezB+JrmTFADAO1MHhvnkDAlLfzgEPRGbHxdZnk2geZM36FAv+Lyc6SENzJP
         eIYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225024; x=1796829824;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jysYzqCFYOomvSaWdT8vRNfUV1mxW30yfS8ln497Hj0=;
        b=xDlxY82BoP8p1Hir9Y8wpmmFxCcKjo8ts4esbjwdG0A9RwWWTWnhUG2vddoUOWAvDD
         OnxdwjWQJzmwm817DVzBlCk7wiezGT60uRzFgUvDlu9Urg9gQhnTFtFyGvncEQvPpxeh
         4kT8ZfYlVFGSYm/ct1fyhfr9PmNSwE+Yt+tAdRij5QS/lClgphVbtl2DulQ7j5imErEo
         qRlMbs3vuYa/boUsxwElDk5VBUbAFFvhpyT4AIe3XiOdgT3NNB1eqV/4+eueX7yuelby
         BHbeFxSaJ4kYXGMYNuNnBzr41RoSpjfw8OKMIq69xQUgxnQz4ELm3sMp8L94c3DXYNgy
         RiFQ==
X-Forwarded-Encrypted: i=1; AL+hErFlk7MM04T6CFxIdF2quAzjZoCMqbeCPNEHlmI9SpArZSp3yFHYs768QPJtWf9C1uN6h5HopXEP/Sux3tuXbC9P@lists.infradead.org
X-Gm-Message-State: APuU4Z9XoUaSSOaEnx9kXbpMo2tZNJBd0OL6n26gUE8/Z1xBKUTMGocz
	RvAiUYraLmXN0RfQUgXB8CDO2dBT2hCczR97mqAWAj+eXCyD/hGMs9ItgcdOEcFwXQxzgX4GjBr
	7azYS15cEsl3mY9kXjaU7TVeM1TPXCcLeehIT1U7M2Q==
X-Gm-Gg: AZFdTZfoZwDsYTwOzVWwK+1l+ZF5H4IX2fx3g/0uQB8cw/sIh/r2qHGg3DHbX4+hjbf
	pjQdSqnjVbVnHXazHbm0nGdvm7nP7zXnw0NLPFzhyLoLWMelsdzqNk1fGSmp7AwgVlQkEMxmjC6
	A5hD9VZzskarn35921wmMZZuFECOhm/kP9OwFu+a0m0wpQXSLjabTcNEDavVE6NPnAAKk1miWSL
	L8nXTxVAy7sU+G+pTw5LY8tR/EwsItB4Guf/c6VdticieMoG3vJ49kqPo53Ha+ulyApTYa4WlEO
	pHNXMOeBq5pDZfQ9vTRQRzrFP36CmfVY35G89vj3/lK16bLCdC2n7zgxiNxI4ZOVCNn7s6orRXx
	ZrYixSsfKRIVBwA0WTlu++5A/BVM/wZoorfgEaQgtXnTHG2jJUwH706QN9DLZ3uVm1L8oTWA=
X-Received: by 2002:a05:690c:6609:b0:8b0:eb93:fba1 with SMTP id
 00721157ae682-8b5204db372mr201202057b3.47.1796225023851; Wed, 02 Dec 2026
 07:23:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
In-Reply-To: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
From: Mathieu Poirier <mathieu.poirier@linaro.org>
Date: Wed, 2 Dec 2026 09:23:32 -0600
X-Gm-Features: Aa3M54pl5wmAzgOL2Aw901Ik0WhLj-AxywZvcpqu4ptluX4dlM58xzTdPNWHxRY
Message-ID: <CANLsYky+1ucU0yS5217hHD2Xiugjg4sc4jy=NdDsWM5fLVx73Q@mail.gmail.com>
Subject: Re: [PATCH v23 0/6] Introduction of a remoteproc tee to load signed firmware
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Fabien Dessenne <fabien.dessenne@foss.st.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Jens Wiklander <jenswi@kernel.org>, op-tee@lists.trustedfirmware.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_072346_062325_B2C87C9F 
X-CRM114-Status: GOOD (  32.96  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for resending that.  It is now in my queue and will get reviewed.

On Wed, 2 Dec 2026 at 08:48, Arnaud Pouliquen
<arnaud.pouliquen@foss.st.com> wrote:
>
> Main updates from version V22[1]:
> --------------------------------
>
> This version drops the devicetree node describing the OP-TEE remoteproc
> Trusted Application (remoteproc-tee.yaml and its
> "80a4c275-0a47-4905-8285-1486a9771a08" compatible). The Trusted
> Application is a firmware service, discovered on the TEE bus by its
> UUID, so it does not need to be described in the devicetree.
>
> The st,rproc-tee property now references the OP-TEE firmware node
> itself, followed by the remote processor identifier assigned by the
> secure firmware.
>
> The mode is selected per remote processor: a remote processor without
> st,rproc-tee is still controlled directly by Linux, so both modes can
> coexist on a platform with several coprocessors (stm32mp2x).
>
> As a consequence, this version:
> - drops "dt-bindings: firmware: Add TEE remoteproc service binding";
> - updates st,stm32-rproc.yaml: st,rproc-tee references the
>   linaro,optee-tz node, st,syscfg-tz is forbidden in TEE mode, and the
>   example no longer defines a firmware node;
> - updates remoteproc_tee.c: the TEE client device no longer gets a DT
>   node, and rproc_tee_register() checks that the phandle targets a
>   linaro,optee-tz node.
>
> It also addresses Sashiko review findings on v22:
> - remoteproc_tee: fix a deadlock between rproc_tee_register() and the
>   auto-boot work, make the teardown paths uninterruptible, always call
>   rproc_del() in rproc_tee_unregister(), handle the removal of the TEE
>   backend while remote processors are registered, and validate the
>   resource table address and size returned by the TEE;
> - remoteproc_tee: REMOTEPROC_TEE is now a tristate, to avoid link
>   errors when OPTEE is built as a module;
> - rproc_pa_to_va(): use a phys_addr_t offset to avoid truncation with
>   LPAE;
> - stm32_rproc: parse st,rproc-tee once, fail instead of deferring
>   forever when the OP-TEE node is disabled, and keep the original
>   remove ordering.
>
> More details are available in each patch commit message.
>
> Main updates from version V21[2]:
> --------------------------------
> This version removes the st,stm32mp1-m4-tee compatibility string,
> which no longer seems to be accepted by the Devicetree maintainers.
> As a consequence, the stm32-rproc-tee driver, introduced to simplify
> the code, is removed. The STM32 integration reuses the existing
> stm32_rproc driver implemented in V19.
>
> Main updates from version V20[3]:
> --------------------------------
> To address Rob's concern on v20 concerning resource declaration under
> the tee node, the child-parent hierarchy was replaced by a phandle.
>
> Main updates from version V19[4]:
> --------------------------------
> Introduction of a dedicated stm32_rproc_tee.c driver and of the
> remoteproc-tee.yaml and st,stm32-rproc-tee.yaml bindings (both dropped
> since).
>
> [1] https://lore.kernel.org/linux-remoteproc/20260414152904.1679724-1-arnaud.pouliquen@foss.st.com/
> [2] https://lore.kernel.org/linux-remoteproc/20260317180329.1207625-1-arnaud.pouliquen@foss.st.com/
> [3] https://lore.kernel.org/linux-remoteproc/20251217153917.3998544-1-arnaud.pouliquen@foss.st.com/
> [4] https://lore.kernel.org/linux-remoteproc/20250625094028.758016-1-arnaud.pouliquen@foss.st.com/
>
> Tested-on:
> ---------
> commit b6a9fa34ce41 ("Linux 7.4-rc4"), STM32MP157C-DK2 with an OP-TEE
> build providing the remoteproc Trusted Application.
>
> Description of the feature:
> --------------------------
> This series proposes the implementation of a remoteproc tee driver to
> communicate with a TEE trusted application responsible for authenticating
> and loading the remoteproc firmware image in an Arm secure context.
>
> 1) Principle:
>
> The remoteproc tee driver provides services to communicate with the OP-TEE
> trusted application running on the Trusted Execution Context (TEE).
> The trusted application in TEE manages the remote processor lifecycle:
>
> - authenticating and loading firmware images,
> - isolating and securing the remote processor memories,
> - supporting multi-firmware (e.g., TF-M + Zephyr on a Cortex-M33),
> - managing the start and stop of the firmware by the TEE.
>
> 2) Format of the signed image:
>
> Refer to:
> https://github.com/OP-TEE/optee_os/blob/master/ta/remoteproc/src/remoteproc_core.c#L18-L57
>
> 3) OP-TEE trusted application API:
>
> Refer to:
> https://github.com/OP-TEE/optee_os/blob/master/ta/remoteproc/include/ta_remoteproc.h
>
> 4) OP-TEE signature script
>
> Refer to:
> https://github.com/OP-TEE/optee_os/blob/master/scripts/sign_rproc_fw.py
>
> Example of usage:
> sign_rproc_fw.py --in <fw1.elf> --in <fw2.elf> --out <signed_fw.sign> --key ${OP-TEE_PATH}/keys/default.pem
>
> 5) Impact on User space Application
>
> No sysfs impact. The user only needs to provide the signed firmware image
> instead of the ELF image.
>
> For more information about the implementation, a presentation is available here
> (note that the format of the signed image has evolved between the presentation
> and the integration in OP-TEE).
>
> https://resources.linaro.org/en/resource/6c5bGvZwUAjX56fvxthxds
>
> ---
> Arnaud Pouliquen (6):
>       dt-bindings: remoteproc: st,stm32-rproc: Add st,rproc-tee
>       remoteproc: core: Introduce rproc_pa_to_va helper
>       remoteproc: Introduce optional release_fw operation
>       remoteproc: Add TEE support
>       remoteproc: stm32: Create sub-functions to request shutdown and release
>       remoteproc: stm32: add OP-TEE backend support
>
>  .../bindings/remoteproc/st,stm32-rproc.yaml        |  50 +-
>  drivers/remoteproc/Kconfig                         |  11 +
>  drivers/remoteproc/Makefile                        |   1 +
>  drivers/remoteproc/remoteproc_core.c               |  56 ++
>  drivers/remoteproc/remoteproc_internal.h           |   6 +
>  drivers/remoteproc/remoteproc_tee.c                | 773 +++++++++++++++++++++
>  drivers/remoteproc/stm32_rproc.c                   | 252 ++++---
>  include/linux/remoteproc.h                         |   6 +
>  include/linux/remoteproc_tee.h                     |  88 +++
>  9 files changed, 1153 insertions(+), 90 deletions(-)
> ---
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
> change-id: 20261202-rproc_tee_v23-b4-8e4faa0aa281
>
> Best regards,
> --
> Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
>

