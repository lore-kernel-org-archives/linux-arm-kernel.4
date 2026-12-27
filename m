Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE732606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 11:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SvaDXAb/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jE/zwNmA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LsR+Xggkx95ANRn7UrGGxkIyC2XOKH0GCSEFJga9TV8=; b=SvaDXAb/SID7dO+N3IMpvJ2Z2O
	QYKkUgkHPqaRFtIF1H/bTGYFanIZWSMOfb9T8pfn8ySdu2p3oj4FSyd9wrhYEXoV+ESkUC/fsmYx9
	ZKsZk/E5TmDwBbBvV0LhBB2n5EyCucQ5OBiIAONVaD6djajlYLy5vxQuNpk37FsLtXmWzBfTr1VTG
	Icn7x/k1R7bjbGzS6uzwvPW5T98AZMvHlkH6/NI9xd6olqzMkmcJarrfN2ZxLvGVrVe+k1Zdj+D9i
	vs/WLjr7OPIkTdeDGEKPRjP9xvZty3/zDClsHlm8UwC4MNSGvpgm8uyMuDeF5Cz7atcElJP4opQ9e
	RJf5+ESw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhmFk-00000000byp-1bzc;
	Sun, 27 Dec 2026 11:17:28 +0000
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhmFi-00000000byI-0Tmo
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 11:17:27 +0000
Received: by mail-pg1-x52d.google.com with SMTP id 41be03b00d2f7-ce1b586179dso2429237a12.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 03:17:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370245; x=1798975045; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LsR+Xggkx95ANRn7UrGGxkIyC2XOKH0GCSEFJga9TV8=;
        b=jE/zwNmAe+20qbZBWvFeZkqjHkhTr46qeImDdo3dCC7zG0g6zA8lnXaIQKor9Q4FiX
         H9cP4mcHyUH3v6sWSD+BmDDvzTCuUYLp2d6G9J8qIjmPAGehDR7wmXDLszOwElq9urZo
         cYDsumk4qZbbxi0+lKlm6TFAhAKAIDbMZkRyScXr4oiSdt+tbSuVajzzJQoPFNEZ/BV8
         GnX4uYOeruNaLLHv11c5HaZYwHLLhiJShBp+yZYXOPt6HcduaOYUM9XxD5PrjYkSUwJL
         MUzq6+xlPUUupGJRAYC8DnP53yrm94QGwEu0gkl/aSQkIRsaBuQ6hIdlakDLGEavkaf6
         VD4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370245; x=1798975045;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LsR+Xggkx95ANRn7UrGGxkIyC2XOKH0GCSEFJga9TV8=;
        b=kT/n3aHpihtAGBX4bN9X3aszt3j1ZX/uBw+MBA0NTu6vttjmLYuTA/B5/iuJ0oTIgq
         tCoCoIEAJ3sxDcJdiddCGdWg3TedKNVDmof2vN1rxeQqhtXt/V8kMyMbDWToUzMFkgNt
         lU1/2ZJeCCzeaQtjbBNpblrfs4gTKsziZvLv5tHUwJzRKyAltcXVR52yGbU4B/YU+cit
         Emi01ovpd/+qx2OeawV14SvUT+kGWvF7+aJ4K8aUzZW9vvZNHKDjhvgU015E+m8o52X6
         POJPyIqNsvKu5bvU0zYRQxJlJEBSqwJVYrWE0iSlOnvEPXsLoJN6qm7C86NrFI84todE
         JoNQ==
X-Forwarded-Encrypted: i=1; AL+hErGuDjoJ0ugQI78Tgf79AdcqTjr8FNDP6vQm/54CQC4MDVtsgAlsPYtoN1a69ycmnLjzqQyyjpRLCVXILKNEdlEA@lists.infradead.org
X-Gm-Message-State: AB4q+uExo7DUa8eLzK/6EaBWSBCWoCw4tZnGvGcXKlTdD37t70A7DZre
	yWAQ/8GloNjG+yCtaVh1DIpMeUA1X5yB8x22LOGmVdoPaZhiCP3WOWHx
X-Gm-Gg: AZFdTZfZlBrmdUaGV3L2OXTp6npwoR5dW679Hp5KcU+Ffi8C1/FoFKxdfGln/jCwZ8t
	4uzpfV6p+5lg3diS2lN2cO5udaS+0Ks5qwCi+oUabWNdYLBvTCEMzoyGVI5n9mCOqoVArsS3YcQ
	QM3sl2d1fpe0a3kdm+0IlpgBRkMsr6qjMVJGUQlZBV38nmzfcvaC2+l6A98S7MptTmu80z5P7O2
	moHFBGCjR4MIqTBgYr+i7YEcfdPSAZK/j1SCEsfdOw7rOUjYlXWsjAzYfIVhuO9oTXsZqVQOiDa
	N9FPZi78uUFmeyGHW+kOc5UzMrn6u1Luwaxk8msBW4nB/SMQBExCga+KBt9K8Evik4m7HuvfhK8
	K8KLhAk90XQeaQcqGSPr1OUMi/8fsPunEetNEzsAckfHuPdM4+a8qxPh5jz/nIxWS/wJ0XEJ9to
	QuEk0EADHQnYAf0MnUN5K1gRKOlCAMVQn3QAqi177JNa0BiWtWcJ6tmJY8MPRpabClAuksauJ1d
	SdUVlIkMrrvS3UXt+hQTM2buyIaZ5zK+Z2FzJBjIWjRShZ0FC99iOO4lff13iR8/97Z3uc/b64s
	uufDUb9v9AHoGic6xGGSWl4DEkb0nYOiYB6dbRBT43WEBNI3iOfTCRrwZULl4Macl4DOOI8sz/0
	58FhwtLv4N6QdB8054pCCPJJs
X-Received: by 2002:a05:6a21:8b0e:b0:42e:5351:5d09 with SMTP id adf61e73a8af0-430dd0320ebmr10944594637.8.1798370244550;
        Sun, 27 Dec 2026 03:17:24 -0800 (PST)
Received: from leo ([140.116.247.122])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457c28d7fsm7984272a12.7.2026.12.27.03.17.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:17:23 -0800 (PST)
From: Po-Kai Wang <ascodeasice@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Po-Kai Wang <ascodeasice@gmail.com>,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Randolph Lin <randolph@andestech.com>
Subject: Allwinner V821: sun300i prefix and compatible strings
Date: Sun, 27 Dec 2026 19:15:44 +0800
Message-ID: <20261227111623.4047143-1-ascodeasice@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_031726_152816_006465F4 
X-CRM114-Status: GOOD (  10.06  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

I am working on pinctrl, CCU and MMC support for the Allwinner V821, a
RISC-V SoC. Before I post v1, I would like to check the compatible
names:

  allwinner,sun300i-v821-pinctrl    0x42000000
  allwinner,sun300i-v821-r-pinctrl  0x42000540
  allwinner,sun300i-v821-ccu        0x42001000
  allwinner,sun300i-v821-aon-ccu    0x4a010000
  allwinner,sun300i-v821-mmc        0x44020000, 0x44021000

1. Are the "sun300i" prefix and these names fine? The BSP calls the SoC
   sun300iw1 [1], and the A27L2 binding patch uses sun300i [2]. I kept
   "aon-ccu" from the BSP because this block has its own PLLs and feeds
   the main CCU. The r-ccu on other SoCs is the PRCM CCU.

2. If the D1 configuration works on the V821, should the MMC compatible
   use "allwinner,sun20i-d1-mmc" as a fallback? I have not tested it on
   the board yet.

3. Randolph: the A27L2 binding patch says Allwinner will submit the V821
   devicetree. Do you know if they also plan to post pinctrl, CCU or MMC
   patches? I do not want to duplicate that work.

I have no user manual, so the addresses come from the BSP [1].

[1] https://github.com/Allwinner-Technology/bsp/blob/8bd39a11cbed347483cf7a606163d7575563b8ce/configs/linux-5.4-ansc/sun300iw1p1.dtsi
[2] https://lore.kernel.org/r/20261116003937.1776888-1-minachou@andestech.com

Thanks,
Po-Kai Wang

