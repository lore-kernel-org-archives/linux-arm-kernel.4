Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A76606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 09:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TMlT36an;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M3nfAo8O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=890oPvrSIEHqtOABa9mgwgb0S0Euzj8IAo6n9TA34T4=; b=TMlT36anzefFrxI4OW0ql3H1Oa
	GOGJcYyKlMtqad+RgpH3j3xSEk8+uUAvqA6C2TUFETfq3M010o5dtjMBjeI4D9fkp5lop0IegUDxH
	HmwIJb8Ejar7IQiC9i2L6knzFsU1nLTjvwXv86h+xOMDbon6XkRiokPf2o/ULzMoQX7LaDNQhFMqJ
	k8MSZjkrZfAQhbb/7LYwL/9xZVgJJXOB8A1nmSXYoz8IhLYo8rVRn4PqjK8ny5dX2NifSg5nqRc5W
	njLeP26WQ7sjoX2Z4fzwbITU0xfbUiqM89N3mPYpiEH5mzjrnz3UmKwldHybT3A2iVD8w/nikykZ+
	55Y0+hTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqNO-00000005Mvm-0xoS;
	Wed, 30 Dec 2026 09:53:46 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqNL-00000005Mv2-2A0L
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 09:53:45 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8b271e573adso3237693b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 01:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624422; x=1799229222; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=890oPvrSIEHqtOABa9mgwgb0S0Euzj8IAo6n9TA34T4=;
        b=M3nfAo8ONnnQ7WeEkKoogbtbyp3qFFNBwcagpkCtcu11563Jp4bda+hCJHNmueH8hd
         f6rSgC4zZf5C4x86NPhyQRyGnGTbPzlUl5Csb2siEOg5qGlsXV9hBY1mP/qgER5z7/rM
         aiJ83OJeyL0uCUyiFq6X9/NAezi0g8mm/97WHt6BF0NGaTfeb/y6G1ipN9DgZBMKtK7z
         CNDQtkA5bkZb4/s2s/W4a5I4vFJjys4ZhsU96KlDHYc/gR9/m+tQ3iIM/XJUOHZeXfUF
         uy4OE7whJqfyZGVOCbV84MKjjtTt4yMRk3kw80IbXjTx6p1XAVvocGllWr/G65hLPHHh
         x5cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624422; x=1799229222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=890oPvrSIEHqtOABa9mgwgb0S0Euzj8IAo6n9TA34T4=;
        b=iRNaDNajQ2Lj8oukMRf3S3QvWBa1llLMFF70a/xKcezYyA5dS/kXax0zEwXV7lsGbJ
         +1pflxqW5iu3Ck+3k9dwxKjUKzDC9dVJHLPEX+3Dbz2do2UhZnp7iY20G0MjVPw2vnKV
         6qjNXepKRqeDjgEBL0dirkGz5QM3riSeO/oFiycCIo6jnNL0YlYo6lAPIc1oxfT/b3/i
         2vxO59EtccleBfyg/mATvFzhrMMcDm3KZmizU4/F+IuI91+Wxs9uDCfgtV0ooqSG3dwf
         CIRjcuS+v/oao1iQMGyyEHJrcttAGwftq27Zgkas+ZnlxaWgsgaFmPDubV9twA322Dhu
         Xypg==
X-Forwarded-Encrypted: i=1; AL+hErHlQ8ubw1g6FK36hGHU+GrSEH2Kl+sIa5xj1ok7kJp6nI3Zr2RwGlfLOfcPmNr3ALX2S7pj2G8JzDOI+u1CHdsD@lists.infradead.org
X-Gm-Message-State: AB4q+uHtR5qS3zPjOKZKTKvJPtrWm+1+hucXuAgucJzArK94RBuNK09B
	/g/Syrkj1ytfy5XkB1ZplnHJfD3QELVFh96kYCLUDzGIONoO1r+Zv8qN
X-Gm-Gg: AZFdTZerBB4UsZdKUpr0JeVqMzpgb+f/swklVzVQKq3rVmV3XGyn83AnYnEpz43pQ7w
	8r22XwmCK6LR8mNqVitMLy8WQSQbjl8U4sZAer/ZyHMDaL6QgtsAXKnUBydnNg6CEWe7KSR07Sl
	DkgNpte1yaxkkS71tkjqOT1HvrdbYUZDWKu2/hChqsMruvAFH7ItPrqvKyrEmRj2k57yPMR9LUT
	Kx7T1xytUOMwXX5Kzvd7zLp7F6bGibAUigvTGaV7xiHYcdBaWc4qrGSu7x25i5sLKqti7XYcuRt
	sizk34mvR/etztxs6Ap0GnTwm7NA7Dd+VPd+Lg6q867Fgdf7vGcVqO4OLv8OFrfJKhxXVeolgeF
	0ih69zef7E9Bog40n9343zBMl1ooSrqwMhE+8f99apuxfnF66VlyqUw3nojymM9JrpXQfy0Y76v
	9XXODbKPr6dccblEj+tgraUwKBJQoMhyCC90PGV0G1F86hHH08T/l/03Ja3aHs/91LFQwtpjPXA
	p/0BSE+NTR/GIcSQCp0TV4o6j5EgjHsFyDc5k1zRYVyCW3FdeqqwWcJA55MdsoX+8EIrdERWmKF
	m9/5FlNbuyV25517hP9bXP3gX3iCoCkHzlWSMvD8SzqwjpquAygNsl2E7yjWvlHTPupi4Rill+3
	MhBqRg6mwm8VkhBEOulmSI4Ola1tqOIloVfPM/yvKGbSEyETlqb+C7Re/Ukaq32+gSQ==
X-Received: by 2002:a05:6a00:2e19:b0:8f2:3ad8:43dc with SMTP id d2e1a72fcca58-8f274d70797mr21438629b3a.24.1798624422114;
        Wed, 30 Dec 2026 01:53:42 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm24167047b3a.20.2026.12.30.01.53.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:53:41 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Hsieh Hung-En <hungen3108@gmail.com>,
	Bob Hui <bg9oxa@163.com>,
	Binbin Zhou <zhoubinbin@loongson.cn>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Romain Perier <romain.perier@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	John Keeping <john@keeping.me.uk>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-sound@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/2] Fix audio sample rate support on ArmSoM Sige5
Date: Wed, 30 Dec 2026 16:53:10 +0700
Message-ID: <20261230095312.164558-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_015343_556324_2FA3CC77 
X-CRM114-Status: GOOD (  11.24  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

The ES8388 audio codec on the ArmSoM Sige5 board currently supports
only 48 kHz for direct playback and capture through the ALSA hardware
PCM device.

This happens because the device tree specifies a fixed MCLK frequency,
which, combined with mclk-fs, adds a PCM constraint limiting the sample
rate to 48 kHz. In addition, the ES8328 codec driver rejects SYSCLK
frequencies outside its predefined MCLK ratio tables even in consumer
mode.

This series fixes both issues by removing the fixed MCLK frequency from
the Sige5 device tree and allowing arbitrary SYSCLK frequencies in
ES8328 consumer mode.

Tested on the ArmSoM Sige5 board with aplay and arecord using the ALSA
hardware PCM device (S16_LE, S24_LE, and S32_LE, 8 kHz - 192 kHz). Most
rates matched the requested values. As expected, 24 kHz, 64 kHz, and
176.4 kHz were configured as 22.05 kHz, 48 kHz, and 192 kHz,
respectively, due to the intersection of the SAI and codec
SNDRV_PCM_RATE_* masks.

Best regards, 
Phuc

bui duc phuc (2):
  arm64: dts: rockchip: Remove fixed MCLK frequency from Sige5
  ASoC: codecs: es8328: Allow arbitrary SYSCLK in consumer mode

 arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts | 1 -
 sound/soc/codecs/es8328.c                            | 6 +++++-
 2 files changed, 5 insertions(+), 2 deletions(-)

-- 
2.43.0


