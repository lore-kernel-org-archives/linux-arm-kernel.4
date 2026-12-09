Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ADE8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JdhaAMNt;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bKuuX+0l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ruzbs7UEFm+f31SjqczU0nT21Huplxpvb50PBmTuRzA=; b=JdhaAMNteKbTPfkDaLUSL3w8hb
	XTvN4LJqqHtfXCRQIhuEuDfBOYjRFrLDfegh30Icug4b0ZPg8JDu3ObZQChcBmQGUo1Nnbir/Sypd
	5nL2JE+1bt9jb0SyfJ500RIZvXn2qNw0mJsoiRl+MgLuURgQlp/LDKUG9aKs3PtL1e0ioA3UJQ2A/
	LEKSHlBIOQqKFM9ilFmL7/eXCDzA37279Y0Rg5akSQ1aYKNWcTYxMU0v/jIhcTgS4xib7ZyLfUYk+
	zULnesl/y30seArM0Xcdh/qB02127oxkoWAj06aBFfvphQXrDXB0dwG25iX68oYhcEgxSoP6ZLNFa
	obQ1kwwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbL2p-0000000Cmyw-3Y1z;
	Wed, 09 Dec 2026 17:01:31 +0000
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbL2m-0000000CmxK-1r4G
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 17:01:31 +0000
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-cc751eddf25so757847a12.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 09:01:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796835686; x=1797440486; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ruzbs7UEFm+f31SjqczU0nT21Huplxpvb50PBmTuRzA=;
        b=bKuuX+0lqN2T+ULwiXW4rEtT3urbSus8aSiReh07L6+mk/ZgI6oIertb0ftILrcehy
         QquC6LS0XtaCsWxF+MmecriM+895D+mNPphYxEkhtiK+YzBcIdJWLbKgLceMsVULIin/
         kFEBnWyxUN7+limWAO/RiD85w8OU+8e7EqK1GIdHyhZLtVDfMsgEhUWq+M7QAIBUmCTn
         Sj9gLGcRN2/RVp5V/nwo6YaZxRn3ZmBDSXGm4u/WgjytubI1QcW76pRb6QlXcsEllmyy
         gcYf+XkaqhhkpWq+OpY5RlJsU8GwFrMPWSlF4B52RSJoBncEKcWLBT+Zx0fnCveyuq1c
         HN9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835686; x=1797440486;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ruzbs7UEFm+f31SjqczU0nT21Huplxpvb50PBmTuRzA=;
        b=TWs8DSKwAMogVzuw85KuzSJt82e0Y9eNrcev/u0vLDqX4k8fOdGsQdAuCNWkhMlMNn
         6ZdXzfp5O8RhDAUNXVIwDt/ZVQFy4z1Byjei3YG08eBRqF6KFmv0k1wHvxegwUFOalFa
         TRU8uedvkJzlxKezsCwMsvoK5ff9rIcnIBAsAGbugNaTGmSJZTGklcGh279Fe2PKadEt
         pIXHjtlvZMwaK0T39knylZjL/CF/1XYZHP8RMXux48Fao5xpkZYxamA0EnpmLZhIpwbg
         MKzFWu6RTm7fI933CedDYXVYAK6q10+taYp532G37Wv3sEiWeWtgzkI7K/t6QmvLfxvS
         zzeQ==
X-Forwarded-Encrypted: i=1; AL+hErH7FyzpzRff+FqRFIuKl9Na/FfnUPnkqX4StoYc/rfvkzJrEws9gW+XXgKzwcVjfFtAzqlladhmFSOrFUNeVzA2@lists.infradead.org
X-Gm-Message-State: APuU4Z/paX0ZOK5UNHnPHMI8WYaMv3Ij08ye7xHWq19Tj4AbzvN9etsu
	WL7occUpK7JFNmQe0kAkpy9PCm5UnskSBEjF2WAIfquKxSJ6dZdqf3+zngvKr1j/oeHFIxsbZ5H
	jqkGQ
X-Gm-Gg: AZFdTZcPfavNM8m0soOW+DiK3Gpq2PA1XlGWWlTLrPvSCgL08SNAG/Vuei1dNu+avCt
	FOF72n9pbFYea7zNQrnEbvIYAMJ5ze6VsKN1qkmCffaaRvc5SOVIlXqjculJAk82lAZWYdr5AAA
	QmD5NNd7560kdQ1H1k3li2Kx7s+XJtkVVT4ft8a9pN51IN13zUih0bMh9bzIByagAOyPfm440PM
	yr8LDeUNcBfpsIAHQCi0X42f6o0DRRYacnJZA4XsThsH/sURze6l+8pIVnZ97i4SDxp82RIzEs1
	wG3huH8pb0c+ynlTSxWTptcQ5dXEVyGdG/V84+GH1XBTQ9R0lrStMeBH2pReCSEPXyNIoqFDDYH
	yGyEqnPmYrNeHDoyUjnpXEXx579h/XNGHGFMNW+HRnGFeEl/Me3OaLtNnwrvCdjSUeX65S2ZC0R
	0eucbVFPzbyBDaQc375qPlMUGqrHod6KLGdhXbM2gNYpa3tZ4CX7icyTC7yW3Np5GVs6lweM8KG
	Qg8TF8ZktWlB/BUatKgzNUiaMmRaP1+J6JRKdlz02K7y7v7R1VdloxHDOiYi+cvMhPyOg+m8caD
	W3lTp6hETas39ZhueWHbM/cfzcjL6+KY9BdRb/BriAr0nyunujb1
X-Received: by 2002:a05:6a20:1e42:b0:41c:92cc:f71 with SMTP id adf61e73a8af0-41c92cc3780mr2562829637.62.1796835685410;
        Wed, 09 Dec 2026 09:01:25 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174704b96sm1843076a12.13.2026.12.09.09.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:01:24 -0800 (PST)
Date: Wed, 9 Dec 2026 11:01:22 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Fabien Dessenne <fabien.dessenne@foss.st.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Jens Wiklander <jenswi@kernel.org>,
	op-tee@lists.trustedfirmware.org
Subject: Re: [PATCH v23 0/6] Introduction of a remoteproc tee to load signed
 firmware
Message-ID: <axmJYvlrn-k-vy3S@p14s>
References: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_090128_662308_797A9AC0 
X-CRM114-Status: GOOD (  33.50  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I started reviewing this set.  Due to its size and my current workload, it will
take me several days.

Thanks,
Mathieu

On Wed, Dec 02, 2026 at 03:48:16PM +0100, Arnaud Pouliquen wrote:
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

