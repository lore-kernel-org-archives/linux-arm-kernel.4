Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1ADD606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 16:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tpsK9wMj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYmNe54k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0vhlSZAD4V8q3YDVrrwHjFnQzXsKKGDa+NNgrySTiLU=; b=tpsK9wMj27rWlk
	G/EVf/4jgCxGnn1VEQMvrvllWCeG5jRnocLGTR9SBp34uxQ8a7FcVTI+/aGKPERfyjVpAmOxTPpDv
	mYoF/l7zSUiUBvDGSSKdG36pQnYyNfJ6ygGBAobDXpl0tc+pDOG39X2yEGxFT74NpLO+IE9nrEN5m
	kd/ki4Nrtux2eLIarYXwNLOKQ0O780PBuoRxnL3Rx41NN6hV4ELmwRMOl8XvqxEbkqkeWj1jhgf2Y
	sUgBfDWdF0OOFla75KJJNr3wB9JyWKEpV6yTdtGjIkODKaFhKVCrCNcrLC9xzMoIKN3e/n1i1U2Eb
	tCFOjOixCBgz42WrxZGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xglly-0000000FVAb-2drI;
	Thu, 24 Dec 2026 16:34:34 +0000
Received: from mail-qk1-x732.google.com ([2607:f8b0:4864:20::732])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgllv-0000000FV9r-3sVx
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 16:34:33 +0000
Received: by mail-qk1-x732.google.com with SMTP id af79cd13be357-9545d18b1bdso314852185a.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 08:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130070; x=1798734870; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0vhlSZAD4V8q3YDVrrwHjFnQzXsKKGDa+NNgrySTiLU=;
        b=SYmNe54kY6ByocSjvTFFHolDUfnSWeji7uI7lf3sdLprarAU1v7R5UgHWwqMf+IVpl
         o6Y2AFTD4pBJ1r8L+aoEoLBd1Z51LIpYDGtoY8+aIOZuwpUZjy+gynjiRmfexuEj/VfX
         sP/QcFf0rj8h6JovVtWE+BDdjEaaLjwxiKy7mJpj5xvdy4qnZI8d7xNS7uT0Ap7r3JUj
         h9TUYXkfSs/WmhxUrf/EISsM6Az8NrvPQlc3tnxRxSCrL9g1TfecRiizI8fEkneYdpEY
         mGuinB3AF4kSD6i8ELKqFx6ihlfxzUcBFazAi45OSC8fZnrxvT6uVDL7NoivxqNlQJ/9
         EH4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130070; x=1798734870;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0vhlSZAD4V8q3YDVrrwHjFnQzXsKKGDa+NNgrySTiLU=;
        b=sizqxPXYQHCe0riBBfOyeOpxfNAaYNQelsIqYFsKauftBpl2cbpRdnr7MySonD7kYF
         xwZhjJo8LvxTAdVB6zMoD2fF7qkEbrvNs4Ru9xBl7wsn9KeJkpeLN6hed6ksLuUmvOuC
         5yE8Uo4mTx70iqtca1R2okwVRr1Z5bt9vGLotjL807dndl9/GRdY9vFv1IQP3Tw0hCct
         Zpiq7R95auVL5RhPu1uJiPb6v0AvSVQvgdfuVoRA25kZ01F36R0WOiCRUZypTsv8jhUZ
         w8T4l6YZM7weTXz9XmbavLTFFlphi1vhhCWGDbWthAdUITrYXPAzT0fCixTgzGYKsQwC
         VjiQ==
X-Forwarded-Encrypted: i=1; AL+hErGzulDPkUNRz8pqp+siwQ1172jvZ/gCfI32ihFQf8Cyd8I+KExdx4ohpIxtvCsZUrfq9nhzBcBOuqatl2/ibSGS@lists.infradead.org
X-Gm-Message-State: AB4q+uHUA5Wpaj52uc18KFZ30i/NNekwjh1ZIdzD814LEpNxrLVeodtp
	rRLucMyMnWm9pn9OkVaTbgVt2wa16hPAu0Y6X/HAuU5lwlCz9GAg9EPj2ZutGUv1
X-Gm-Gg: AZFdTZcVs00AL2W7YTE1Z5TsE9Jqh8KmH3AbQD9S9lZqfkND8iyQbfcwrBYJJrm764k
	tCATwTt8YT4JRN3KBRMrMZI9IUAIG3hh5djRSIjh9L/bGhxV30JP+wMRUfsMNQCsQIXc/sT/d5Z
	sGbS88hYAb2vXodgSnyTYRpx6AqZsRjRY89F2Udw2Ryf3UBWER01ataRcASTCsd9ZQDrDuDRBCk
	To6dsNfBVOKP9FMocqOtzFUyXr3ELoKwOk+vG02LHN2U/0yv2sAWM+YBjP3XU7LrvjOWglJIE/z
	NkOSOxsjSjVlhwEud+TBjD3248uo7FLC5uEILUyOXCugK109F9QgqZdifNWNvXnxkw10Hp9Mp/e
	icrSHbUK/j0/w4TOCBJMLGmK9F1+agUlwtMybgGuSbY4FN6xXPgW8CmGoOIpzyC/t7Bfe8U9Sse
	TZoB1qO1X9BMH56C/DBKzCvxo2PPC/KjeKl8JQzXWS7q26GEvLDVERY5rdxFOAyKIK84ImyWg2v
	7zLLraNOi/4GfquvcrPRZ0OvNIQTo3Ksymvq/jd5yMynMrd1w1a+RW9oJ+QUDJpgJVksp2GxtPZ
	UBSvFnGSmLz+32LjmxrVcbzTvM2JH48CM2fzwp7/U6VwInsuz8tnIDoURE6ag/EHLfUrGQxnIsu
	Vf+aMcUUMlTk3ka8OpV98R6A=
X-Received: by 2002:a05:620a:1a04:b0:95c:5f1f:88c0 with SMTP id af79cd13be357-95c5f1f89c5mr44608785a.80.1798130070479;
        Thu, 24 Dec 2026 08:34:30 -0800 (PST)
Received: from AMD.home.local (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f6b37sm1324694885a.25.2026.12.24.08.34.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:34:30 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: wens@kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	"Alastair D'Silva" <alastair@d-silva.org>,
	linux-gpio@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
Date: Thu, 24 Dec 2026 11:34:28 -0500
Message-ID: <20261224-0345Z-a733-pinctrl-auto-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221131357.2904549-1-wens@kernel.org>
References: <20261221131357.2904549-1-wens@kernel.org>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_083432_004554_96237263 
X-CRM114-Status: GOOD (  12.63  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chen-Yu,

On Mon, Dec 21, 2026 at 09:13:56PM +0800, Chen-Yu Tsai wrote:
> - Writing 0b10 (0xaaaaaaaa) enables adaptive mode as intended, restoring
>   1.8 V eMMC at 150 MHz 8-bit HS200 while keeping 3.3 V banks (SD card
>   on PF and RGMII Gigabit Ethernet on PH) working simultaneously.

Could we check PC on the Cubie A7S before changing all the banks on
both PIO controllers? Norman reported that with PC left at 0b10 by
the boot chain, mmc_select_hs400es failed with -110 on his A7S [1].
Both 0b01 and 0b11 worked for him.

That's a different failure from the -EILSEQ at 50 MHz on the A7A.
Norman, could you check whether your A7S still reaches HS400ES with
this patch, and whether HS200 works if you limit it to that mode?

> which states that the GPIO groups default to adaptive mode and that
> "In adaptive mode, each bit is set as 10 in GPIO_POW_MOD_SEL."

Which revision are you using? In A733 User Manual V1.00, section
18.14.4.6 gives 3.3 V as the default and says to use 0b01 for adaptive
mode except on C/E/K, where it says 0b10. Section 18.14.3.6 gives 2
for adaptive mode, but the tables in 18.14.6.1 and 18.14.7.20 list
0b01 as auto and 0b10 as 3.3 V.

Could you share GPIO_POW_MOD_SEL (0x02000040) and GPIO_POW_VAL
(0x02000048) on the A7A for the failing and working cases, and check
whether changing just PC (bits 5:4 of GPIO_POW_MOD_SEL) is enough?
PF and PH working at 3.3 V would be consistent with either fixed
3.3 V or auto. One other bank to check is PG on the Cubie A7Z, where
sun60i-a733-cubie-a7z.dts specifies a 1.8 V supply.

I haven't tested this patch. I don't have eMMC on my A7S to check PC.

[1] https://lore.kernel.org/r/wzwsbUKM-fEhYpTIhswvHly5oyuMCPDOExJEWjbSf-OS3Lrwx2H_l9CUfuMITJUK5CyEz4pNojUFRzjDDczUQmX_LmSWwF7DVSceD34XeHY=@proton.me

Thanks,
Enzo

