Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94404606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 11:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sHY7rBFR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRdbRddc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NHJdWR3og8FOHF5bxVCC8lgt9MsdDbAyEVCP/Nincq8=; b=sHY7rBFR6adJoW
	CcWhbuEVGeR5FqenZio9nzEKigrAFxTaJBtYKxvUAYAFx9QhWLlBgoxVamBDNaZcC4OLR9go1n6EL
	QjXL3T2kdvMbGZp67ctxVvGMYywdD6FE2EaG1TbL64ZGnh4aoGu9zLQp3aZJobzi0cSg/jY/bX3Az
	TttlwICsIy5mS9s6oPG8a3dHrQElm38GbqRJf5ByHidN2fz62bqN0Qgj2MrTuq1qchp3Jcn4ReGSw
	6Xm4wpft5I7Rx+cMkkAlSWnxafjH1HThpXS4FwFUpA82uLgjfyUQXrocODKGVOEDHJtpLidwzfd8X
	9UdRtCkYvEeyQtZ1aP6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8uC-000000027Z4-2AgC;
	Mon, 28 Dec 2026 11:28:44 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8u9-000000027Yd-1BFn
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 11:28:42 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4f16c8604f0so328460f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 03:28:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798457319; x=1799062119; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NHJdWR3og8FOHF5bxVCC8lgt9MsdDbAyEVCP/Nincq8=;
        b=sRdbRddctebNKtAF+4aWPtl2wFtk8BmXWG9pFnGCF3lPjIrJv+2/uC7317s49MVnub
         xUUR1jZposrWZv2QZjqgTVqhfetudwGf9t6d7Wt+B3GM3JWuc1/nvVQaasN3/EDIbZ0r
         pS7HdAd0IhlqfW4zNK169WaXy33AhiJsM41jU55h355QjQjKBxVKghTmAp3+NeShdhXE
         ICZY+KCxi1rq2QxJmuHu+dQWBjlBXGJZRT7pAZFvyGnol6bUbmeRzgzJKUUtzohUy87A
         E/kFWAC/q5asWfFLrL/pVYdcNfywHHO0xVRl2hHjnvnIV2mkSl/AurJdFDqi5mAe3Sto
         6SMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457319; x=1799062119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NHJdWR3og8FOHF5bxVCC8lgt9MsdDbAyEVCP/Nincq8=;
        b=bYPAUVVSua37QYQptyM+W63vJsLDwXXbjvMu1S5Uy8fbpEKilVKmr/Nm/bawoeLG1e
         tj65Ar99ErjYxvkrPNrx/FOYcPCSV857fDkfuhLnd54ec0MmYiWZQ366ERJROWMuWhY8
         q8Fz1gnS+uKNvoebp6+aD9A8rC8ZwMBzrXLGUz0zph2GavX8eW3jjcrVVBZY/uo2kODX
         5iKswp4oYTPhoD1tncxYHZTqKRogExFH8/mNMbyGh/MF1kDGou1bFmZpRQz1QjpBDryq
         2NNBOSTGqSBXTtEPvoXtCoJMOxOVxa0UjKL7pMPZKD0BAGVNfO2ET1lTe7v5jB4Sg3WU
         lFkw==
X-Gm-Message-State: AB4q+uGXX6VU7fY6cfaM0wC5t2ht9S/ATOYeH666Z8Tw93OD4zVgrWtD
	I6ml6JleUK5I2KgV0egXScBTF9AEr+o+yEuEQyEFknX0XFTxe2qCJn/2
X-Gm-Gg: AZFdTZfcgmARJ6/9OsCWApo/XNItxX1RiI9VvYdojfEyufneXbGru1mKilsV0bRMBov
	JkHWFtk8ATrYOp57T6J3DbGcR3VK4dm8L6MBUVlkrbQ9qRFthW9vWXu0tFTJEhgaVhNELpDSWYI
	puR2okz7bg8r3VShotu3i0u3PCUTDkc09DvJZ+A7BPfi9e1+/5C7SMTF1aUmL4YTsO7+42AGIpR
	QC6aB+oPk9bayfnOYT8oo4OdWFLGuY2cyPyqoTNRz1pJ9+s7XZPRkDeTNEWbt38YzWOJ9eFwQMs
	QpiQ0X94uHO3EGEnTULDe5/l5tbXxr2yo83utlQd/UN2kwbtpSgMIDtNl4h0M9kx8HFDEqoLSL1
	bKSB4GYve0ID4fY7P2AK+xkgv98oRhfsWP9S+QnrUYTWKst+LCIW5oxXygP67Jc4EjeSfq/1EhV
	kkw6Mg4DDDiffRfDuuw+aX2weAsbhVhvefkT7UbgDNm/bdDf8Yksh4JsBQdTijUo5XBtaPHP7/8
	0Z7f2BmzKOsa46YCLG16ZLqCkPKLIdFXxz6rDrk8vLT2oX42ruzSkpRAbW2v4fouBC+e4WVLeKa
	XiA3RY76Jad+abNR5dFdDXKSO/g04BvjCrgHbMHXwos7koW3s0vtgynO9HrNwgFS1c1Ef+aURV7
	HAvZXoBlJT/YapGEUD2j2TA39IDDt9l3sXutMIGZxZD1Qxe/32e6M/CiC+VZEzbtb6bsa/UFIpS
	0=
X-Received: by 2002:a05:6000:41de:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4effbcc015cmr34157002f8f.15.1798457319364;
        Mon, 28 Dec 2026 03:28:39 -0800 (PST)
Received: from DESKTOP-C7CH80I.localdomain ([154.121.26.239])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm37685333f8f.32.2026.12.28.03.28.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:28:39 -0800 (PST)
From: Mohammed Benachir <hacenbm144@gmail.com>
To: youngmin.nam@samsung.com,
	krzk@kernel.org,
	s.nawrocki@samsung.com,
	alim.akhtar@samsung.com,
	linus.walleij@linaro.org,
	peter.griffin@linaro.org,
	semen.protsenko@linaro.org,
	ivo.ivanov.ivanov1@gmail.com
Cc: linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/5] pinctrl: samsung: fix incorrect pin-bank entries on Exynos2200/7885/8890/8895
Date: Mon, 28 Dec 2026 11:24:58 +0000
Message-ID: <20261228112458.589-1-hacenbm144@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20251202093613.852109-3-youngmin.nam@samsung.com>
References: <20251202093613.852109-3-youngmin.nam@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_032841_334501_1CE8AEFB 
X-CRM114-Status: GOOD (  13.26  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Youngmin,

On Tue, 2 Dec 2025 at 18:36, Youngmin Nam wrote:
> Exynos2200
> - gpq0/1/2 were using EXYNOS_PIN_BANK_EINTN(), which implies a
>   'bank_type_off' layout (.fld_width = {4,1,2,2,2,2}).
> - Per the SoC TRM these banks must use the 'alive' layout
>   (.fld_width = {4,1,4,4}).

I tested the Exynos2200 part of this patch on a Galaxy S22 Ultra
(SM-S908B, b0s): patches 1/5 and 2/5 on a 6.17 kernel with my
own drivers and two SELinux fixes. The Exynos8890 hunks do not apply there
because 6.17 does not have that SoC, I left them out.

The patch is right, gpq0/1/2 have 4-bit pull and drive fields. Registers
of the alive controller (0x15850000):

         PUD      DRV
  gpq0   0x3330   0x00
  gpq1   0x0011   0x44
  gpq2   0x0011   0x00

gpq0 was set by my Bluetooth driver (pull-up on pins 1 to 3). gpq1 and
gpq2 have two pins each and I know of nothing in my kernel that sets them,
so these should be the values left by the bootloader.

"pins" in debugfs, the lines that differ:

            before            after
  gpq0-1    PUD 0  DRV 0      PUD 3  DRV 0
  gpq0-3    PUD 0  DRV 0      PUD 3  DRV 0
  gpq1-0    PUD 1  DRV 0      PUD 1  DRV 4
  gpq1-1    PUD 0  DRV 1      PUD 1  DRV 4
  gpq2-1    PUD 0  DRV 0      PUD 1  DRV 0

With the patch I also let the driver write the same pull values again
through pin_config_set() for all 8 pins, and the registers did not change.
gpq0 is the UART of the Bluetooth chip (uart1_bus in
exynos2200-pinctrl.dtsi, all four pins with pull-up). From the code, the
old table would write 0xff there instead of 0x3333.

The phone boots Android with this kernel. Music and a phone call over
Bluetooth work. They also worked before, because my Bluetooth driver sets
these pins itself.

Not tested: patch 3/5 (FLTCON) and system suspend.

Tested-by: Mohammed Benachir <hacenbm144@gmail.com> # Exynos2200

I used an AI assistant (Claude) for the test modules and this mail.

Regards,
Mohammed

