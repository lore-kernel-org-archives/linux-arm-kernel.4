Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7689D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 01:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YffImAIP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpCLacdY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/h2Z6+hXT2N4V/8VHSd9OClLPwxgU6AhOtv8nlB9x1Q=; b=YffImAIPRc2osP
	whq3hP0umWqcHKTvGHSFRfaoWK11BJP3x7iuOyj5RFVRBfmOmteGuFAz+HL8r4XRAKRkrtqFvj6lZ
	BMTKwmHAlVR8AkizX28Vbn/+Z4FinSuIVYdc7aSF49Vr2UllE/Qrdq5U3XO3DOmwDCN5Yyc6Xl8NR
	afeYG8In1/LUPPAXLZ6MgZXMuul8VNV2a1iTDWnf+2kogyWBWTIUgjl0rzMSagD6QU7iFBe77WmLV
	8Pknss3PVVLsaZ1Xc40k6LHJnhjgvZ3JAc6O4uR/BQiVzoz/TyFUv9jANatE9srjwTVvpjQh9HSvI
	y2MwN7syG2zLLOgKzvKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZesw-00000001scL-3w6x;
	Sat, 05 Dec 2026 01:48:26 +0000
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZesr-00000001sc2-1qzy
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 01:48:21 +0000
Received: by mail-dl1-x1234.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso3008563c88.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 17:48:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796435296; x=1797040096; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/h2Z6+hXT2N4V/8VHSd9OClLPwxgU6AhOtv8nlB9x1Q=;
        b=IpCLacdYEqmskJcThAXPWSqP2PnFzkvnWsCpbEqEV0EusnT7nUQQ9cbof4iO4+hldz
         6UlbIfX+ABI8LC+oAljIMi7IR4/Zof3mPJJ543n7uf0QoydwDFP2YKyXk4Us/+4k8NNw
         EQiki2Vul1y3o6CKXHm3MASnNG3Gmgq0yQYyomoYTaVsX2yv5PyfmBxKvOFZfQZxbAQS
         nQKe5+O20uwHJDe9svsUvfZ/hH/ZAtuqwPVAkpM2PXrZX+PZf1jkIzLkPXpIllKVEv6P
         tkiuT8R1ZsVn7e8BWg/XKYTKVayNnvHebiWvmc3y8pHYhozfjl9pe3S+IPYJimBb7hxp
         5VYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796435296; x=1797040096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/h2Z6+hXT2N4V/8VHSd9OClLPwxgU6AhOtv8nlB9x1Q=;
        b=pu+qtXpn8tiV2cs80RXVj52aAWSBVPzMCYCsiZbm2+B29Dpx+d+nNasCWOWJKlvIE4
         rvYM29l9iuFEfGmF/SCEBXt0Lul1C6m1EX+wt7bV1bADClmBFjkKPivS5782lmqy3D99
         XzZ6XBQ32n2xzT4iZimfc/qDIRaUPhaWR/eUk5Qcgut7sp6ih2u2ClvUfpn9BHyPzWkE
         qln5tPlR3Wfulgo9Z29xNm0JbvgR1hsxvn+VfxNb5u4e5/HnFyKC5Ph+dj6T6ctxEn9Z
         auOMm1HBkjTny+hRiH5ac4584X+32NnBinEBPELwW7M4AwUPKcIfDSnSXlinNeuz+7a2
         slxw==
X-Forwarded-Encrypted: i=1; AL+hErEb/hMYr21x+AAoIaoTj5rxpV7TWLAvmCKoqhtXgYPw+1vUntwfxIHJlVB2oyq5RcbdFfcepJOVsjh2Y26AFaYC@lists.infradead.org
X-Gm-Message-State: APuU4Z/mnymxQ1v4htZznH4BoH5Q/I689Uj6dGCHU7Uw/x1/p8VFlQn4
	3L1XLMZL8VzKW8IrYxpfwzPKI0DLlNT0fPBd9CzaHdbkxW3URG1r66Sh
X-Gm-Gg: AZFdTZekRtaR4mdfB8AQSshqZ3I9sMrWfDjYNNyBe4z2p4Hcfg2Hjbgza1ADPLzMaFa
	ivK8Na/yLZRrfgOzzwpMdCmdwL667MBDmoG6iJlfpe9ZoJeYoeh7keYABM7STZyJtfG03aPuYhb
	8EeTNnVo/NFw5q1ZxU7jKLpSfo3XxCyKsnS9JcmphfDKaAoa0ZcEYsVUxDt8nWkhkTWQ60i0oxd
	C5CgiCHaswMTS5yq5rUsQvuNSDTmpainB0HVK/Gc7W3K5yNX/YplZrZQ7zkEJMgWzavcI1mPOqB
	97GN1cLQnTAzZnlAlCSYpF7IrgCPRqqZ0GbeRoLIYX7Q/XZQzawjeJ1XsVeYlgudKBJ1j96Ck5A
	yV/fybxdNRr6p+/4ZSOIgVyPY8ESnMm0QI6KuR7sm7MXFyDxhX3t0Q26gYe3cIdDc+Yp51OOzD2
	4JRXxim0WoezrX8vX8AtBvI0TZoqLCCutAa+KtOY22i/3a49dEbebU6jTWQDR3pA3JEGOH02tCU
	ctF/K1eJUUd7TrI/UvfZcEkFFs8BaGhclwyrp3JkaTnLzAwPCNHp0rb+laaQ9fID/3v5IfbKqHq
	eQ/DajWr6bjlwIVJYvVAPWdznrZ4oaOUSTQXMxLaYFyxsvhkebDIGJ0=
X-Received: by 2002:a05:701b:2203:b0:1b5:c1c7:6a4a with SMTP id a92af1059eb24-1b5d70ed213mr3292295c88.25.1796435296131;
        Fri, 04 Dec 2026 17:48:16 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:ebce])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm11495992c88.4.2026.12.04.17.48.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:48:15 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Frank Li <Frank.Li@nxp.com>,
	Mark Brown <broonie@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alistair Francis <alistair@alistair23.me>,
	Andreas Kemnade <andreas@kemnade.info>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 2/2] ARM: imx_v6_v7_defconfig: drop the SY7636A MFD option
Date: Sat,  5 Dec 2026 01:47:12 +0000
Message-ID: <20261205014712.44844-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129234207.138115-3-pmazzini@gmail.com>
References: <20261129234207.138115-1-pmazzini@gmail.com> <20261129234207.138115-3-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_174817_502776_82C1B351 
X-CRM114-Status: UNSURE (   8.18  )
X-CRM114-Notice: Please train this message.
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

On Sun, Nov 29, 2026 at 11:42:07PM +0000, Pablo Mazzini wrote:
> The SY7636A is no longer bound through an MFD.

Hi Frank,

Could you ack this, so Mark can take both patches? 1/2 is acked by
Guenter, and both depend on 5f828ac25ef9 in regulator for-7.5.

Thanks,
Pablo

