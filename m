Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D43D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 23:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pzREQ5Gl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybje83VF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vaTPuT/v5P45zoHdF30pO/NOPcNamdnndcMIFTsyM/4=; b=pzREQ5GlNpGJizSPFAo83JRGkk
	K63chxa7yAde8EFc4+YMe7uwDzpfDa8lyZ4h0mIcgnQyt75v3A6TrwBAwH0NB+6GK+X6qrNWKB4d+
	dhvbQt6AHdT6vBay49bFxPdQg7iQj/0mvsgCoYaLXI4S7LIQ67qqdS1A2Xm3O83H15tPwTK1lrxvf
	ZggvjnU1jeenU7A3PutxgIOyeN+kL2ZkiNTxhyQQMEtjmFnlbNEty5UlbQ81QQj/HsHTDesXziVEn
	m0NJgUip7t5RNAvCXujPQR9Pm0M1RIAJyP9rYkhL9U1PWCWW7i4w9vo4awkCyEZQd+waTg5teVakN
	N3RKLhpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhao1-00000000IDI-1MsJ;
	Sat, 26 Dec 2026 23:04:05 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhanz-00000000ICV-0QWw
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 23:04:04 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38ab8092b33so6712040eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 15:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326242; x=1798931042; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vaTPuT/v5P45zoHdF30pO/NOPcNamdnndcMIFTsyM/4=;
        b=ybje83VF42ZmkidUJawyxAEI87ohnhVM91DIqlAU5WLd4Ya+0ui9z6/9ZCflhsK3ij
         qsrqWKJkt9IbfhozYRBi6lhbzOjL+Y4hLqsuY2BArtelyR+MeOoc0vJYAz7Jsf9mkR+y
         koGYR9/CyHL1D1xZoaCGqtx8/i3xDFZklzNdCqUUHr8BEqB+Kc09WU39BnDHZgSGT5L2
         NcgX6RUZihc0eejpUPodbqoipNx/nCK0gYWQM8JdrLoeDwBEXusOGr/89gMaQL8gikff
         062J+lVjQd+UBgMNjzgMPGc6C/8FP1yp55+5ry+vQHLgiVXKgeo9sQg7DsIwnOGY+Dxa
         t6Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326242; x=1798931042;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vaTPuT/v5P45zoHdF30pO/NOPcNamdnndcMIFTsyM/4=;
        b=1GnXda3FFyti8JG7+/8Plm3FxpAVz4Y5sGgYpO296XUTJA6efDY9O3E4+XRTDMAW+W
         0VEZO/lNU7VSydHipQqEI8HRt1jlongs0dwEWs0+1jhHQ3mFfuNF+WqoZWbeNzC1Kz58
         yWoTBgx2WwGBHLN+MhEFprZOOCzlGE3JITGv4Qy+Lavr6ETlc7DQIRUL8q3vuWQX97ht
         8+WnEppz4BQdwh6cv9Dq0zldXF1OP82J6W8FBJMOqZmHFqrMoGAJyugzCxErYKn8YBBx
         nchMu1k1PPeaH0gXrHwZ8DJNHvQXxWs5O7BpbIvNt2VGWX/0/SC2nwaiGzRsFetebbIp
         w16Q==
X-Forwarded-Encrypted: i=1; AL+hErHZbYU1/zgIfqQFgWkuUswdma9sYk0XjlRsoz1rXcfMzKTsR0btxmPF0A+TBl6wz02mTc0Y1E1ei+HAGmKHSgb1@lists.infradead.org
X-Gm-Message-State: AB4q+uHHVtqOt/jKJYeQ4VoRVDxb8XgGOVvLwC/D7LBd5DgNdwxJU9N4
	ZFYHJkGo/RKOPKz9WOnghEa0OPRzzxx+a1FYL5pSrrvJV4HicmlOzQOh
X-Gm-Gg: AZFdTZcRAdn7OBfRWz7oc8G3mv96TILMQcCC0fmZFu/uD1GkYx2Uy9Daam4y74DT7Qx
	2oiBXWGqo3c/bv2rUj2u+7OVcewb8mqYWJnde7UBJuHznjLWE0klF9QHjXoxhzeRKaSW2OEYsr5
	cj+WPfSeaXoVe8ehY6uDnsiYbtjE3G5x3lAiThgZn8b2z6gtygkpQ/xclUKTIp6+Wzlk+71wR+U
	x1MZaWEjIDi1lUCD1Po12IhOR/wGvti6bquNUA5bmNU4YS4xqTdt/LnxkkBNjXR3iKrKiqbCllw
	wc6KNPVvZeAqHZNg+Jp3G8lu98jEYlOfcyCEg52BPQhfOad56vFupekZZtD7XyIQvdOeOYzQdTd
	n46V+VtRpn8aOJiJ6IU7d1A998dtANZieTg3HFDsrGswc6iQf59vAaQ2TiX+sdCNSN7AWuKTwHD
	YRRgdF4KSV4prZkIO1uF47sxlraMggoNscBGaFEh4jUQJ5hz+SwyoYHgZU+h1TBQPt3Mrto8Ca9
	O8w95AmOzHl8nMhLBf3kwvKUUUtB+9TRrMzt2dt4BYKB16hHv5HSQAybodadV3uWntQ81tUPm/R
	/qKmkwUwUA7BRX5yMzXijhmvnRNW6Uk2r3dPkI1V3y5uK4aVvc+IbwqJ/rMya/V5L39le07ydJH
	+i3LmAqvSVhCPkWM=
X-Received: by 2002:a05:7300:4349:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38b278aff55mr21436057eec.12.1798326242042;
        Sat, 26 Dec 2026 15:04:02 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm37656473eec.28.2026.12.26.15.04.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:04:01 -0800 (PST)
Date: Sat, 26 Dec 2026 15:03:58 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: iasnezhkov@gmail.com
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	linux-input@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] Input: mtk-pmic-keys - fix TOP_RST_MISC layout on
 MT6357/MT6358
Message-ID: <azBHx9rgWDGZQsYu@google.com>
References: <20261126000706.15649-1-iasnezhkov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126000706.15649-1-iasnezhkov@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_150403_158243_5BBBC9AF 
X-CRM114-Status: GOOD (  16.78  )
X-Spam-Score: 1.5 (+)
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
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 12:07:06AM +0000, Ilia Snezhkov via B4 Relay wrote:
> The long-press reset setup of mtk-pmic-keys programs TOP_RST_MISC of
> MT6357 and MT6358/MT6366 with the MT6397 bit layout. On these PMICs the
> reset enable is bit 9, the home key mode bit 8 and the time bits 13:12,
> while bits 0, 1 and 5 hold the PMIC watchdog reset setup done by the
> boot firmware. MT6357 additionally passes the array index
> MTK_PMIC_HOMEKEY_INDEX as its home key mask.
> 
> Patch 1 fixes MT6358 (also used by MT6366), with a register read from an
> MT6366 board as evidence. Patch 2 fixes MT6357 from public sources only.
> 
> Sources (all public):
>  - coreboot: src/soc/mediatek/mt8183/mt6358.c, src/soc/mediatek/mt8186/mt6366.c
>    and src/soc/mediatek/common/mt6359p.c, pmic_wdt_set()
>  - MediaTek LK2 as published by Gigaset (github.com/Gigaset-dev/lk2):
>    platform/mediatek/common/pmic/mt6358/mt6358_psc.c
>  - MediaTek's downstream drivers/input/keyboard/mtk-pmic-keys.c as
>    published in vendor GPL releases (e.g. OnePlusOSS
>    android_kernel_oneplus_mt6789, MotorolaMobilityLLC
>    kernel-kernel_device_modules-6.6)
> 
> Not addressed here: MT6359. MediaTek's downstream driver uses the same
> layout for it, but MediaTek's MT6359P header and coreboot place
> TOP_RST_MISC at 0x14a with 0x14c being its _SET alias, while
> include/linux/mfd/mt6359/registers.h has 0x14c. Someone with MT6359
> hardware should check mt6359_regs separately.
> 
> Found and drafted with an AI coding assistant by comparing the driver
> against the sources above. Not compile-tested in this form
> (both patches only change constants); not run on MT6357 or MT6358
> hardware with the mainline driver.
> 
> Ilia Snezhkov (2):
>   Input: mtk-pmic-keys - fix MT6358 long-press reset bits
>   Input: mtk-pmic-keys - fix MT6357 long-press reset bits

Applied the lot, thank you.

-- 
Dmitry

