Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5293E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 17:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fxd3j+YY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bwnAeb70
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fK41tN3PDNzwT5DXPd43LC8J/F9QKOvgqF2OSGE1yfY=; b=fxd3j+YY36M2jj
	8i8ZZI3sTRwoHrIIRjUdBu1nDpdEVkrB3uEGVaOk18WwjexlUygH2uqz8m+7lRMRfQdp5BeUGhbve
	DvWPHUqyIk7O578znXhbjh8uGcDgs4TOWHw299IvjduXXbB6f9rnqZlgvAGuhbkmcJBTS7xS+tlSx
	KnjQ7OY4N58+jMJ8R6bajLcfJT7d6FCeQ01AEXRxdVWpQGecBUnD4Td3LappTCVGE0fATzFkHS681
	IBFo/rUhU21A0Js9Qj8I/qWJhdDFKy2fZ9SX4J6Ti/GZ+Yl8PVSQ5it7HvJr6vM6qot2P4uNKISuZ
	IwxOtaPzn7/KMR+nyUeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEbl-00000002fMy-0ATn;
	Mon, 28 Dec 2026 17:34:05 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEbi-00000002fM6-1wX9
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 17:34:03 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so44906565e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 09:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479240; x=1799084040; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fK41tN3PDNzwT5DXPd43LC8J/F9QKOvgqF2OSGE1yfY=;
        b=bwnAeb707dzYP2r3+wt0ofyKlJmAwNOQjAmYdNK7aC2udRkFBLRVL65l7r5kbUOje7
         HgcgyMMCE9Igt5njk5Ri31v7lTVkhNkWnbPNHOGoTdOsYoyLl7jP5OaeqUkpq1tbtyrX
         0vpom3lBC7/7z5lZVUcFd3writ4XCC6VLDOZLpLnV56I4E4S0HksqGjmx9NgYV20JrO6
         Z3pCLosto//9V1UzDwjy3HmGgn0Mmn7+QQZ3HHchWKKM779a/QklySHbykeinnHRXyji
         HJzcWXy+HcEbwL7KIOtuY6h20iHgbM2fywejPJquAp3lrOum9YRTtPtOOYawtJdwGCwZ
         soBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479240; x=1799084040;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fK41tN3PDNzwT5DXPd43LC8J/F9QKOvgqF2OSGE1yfY=;
        b=OWthxuPRcrm4jnIBC37J9PgfDj+q6gVlHFud6vSQxov/GG6bkaBxH4OiAMh3xhIxQC
         AQ+obYMXJMgX39YxWnKJhF8E8I/NnvtcTFOlUid0yYCKb5/vExtqcFkXAR1zx5jqtUFl
         z+sRsC5mu3x6ROYmtYuSHXJWHCsif9DUQDB2nxyqS9swHSQMZe85G1XZJXeqxnCSvPo4
         2mMb7nXi47LTliKGDCo1dqS0n2WEBsAO63c7FXgmeglSiQ+Skw35u0oyQAzFJjyF2Uck
         xiA/OSzzoAaKndLCzXFPIPNzQefqqRmsfjgeDotRe6KXnLCoQviKxHHtdf27W2kU8L67
         H9eg==
X-Forwarded-Encrypted: i=1; AL+hErHwY2Pa/Z1YMDyAG9LcJwzJiNaqZJIUw0Zdiy/e8Y/MuAmtdRfDeyQlHXem4CPmRKQERXsW6cGjQ/Mln/xvd9CE@lists.infradead.org
X-Gm-Message-State: AB4q+uGQZSlm/DwDfdFUdR6Xvx4WV5+2eWVfLake0DhAdOgCDPwGGVeP
	H8WTG0YxNFjSfZ+ZrYCUcTqIyPBzOTwe39YaJA8og1bR5GswX/LX7AfH
X-Gm-Gg: AZFdTZe4d9s6ElpR16ROlifz2T86Oje6E0oCxmjROXYBv0QtOzAfdxJUXd2NrF2AiLv
	dncSHJ9Zl9ODCmNR0tMPUBGYzd09w+6haMiEYb9X/qbxQJRcqr1oGUJopx6HRCUCK2IJ5lskvPD
	K6Y284sFYfYZT8F7Hf4Kpw9f64/oSzpEtT/MbgBININYX1MDdoahlfKSap+qaGP+0S46eOv3Lud
	iF+kxbXQbmFLdV/msH1lMJwnrdcT02DJqtyeAhvNFPQHFGan8silJ/y+lyjOI8vcUXX4ZeHZiBu
	Grn3QOqAFf6AxQFQiC4gAC+LtP4t6Q8ydiw4Xty0QQoMwOd7+TuhBpzRIIrG9GMsQ+yJeECrmyd
	4eo+/i32b6L80Nbad+i+Mi4FA0VF/k9zgnw/Sn9JSHaKNBXacO1KZs7ZzpullbTRQFRacTa/pou
	hfrFHid1bhhfpQuPFQPV0JT0e6FX3bkOODotsOTUXSjPXJNMsK2M9CsOFvsJSsgH6mRZQ79qup2
	0Ouf+l9VdrzL3DvmO/UlYaCxwzaIkbvEN40zHvUBaZXbFebVb6RWK3Gxvdpg/pyOlJuZ69DC+m8
	gb7H4mE0uUCMvZ/BA7Jnbqeccuuz1AOnyyBBF6rneoLqW6XwmVEhPOI2Gz0D3As1TWWJeamA0fT
	bV2tUauceDKKhHKeF0uT/i4Zp+7FrgADb5PZIJ+PT6oEdWA1kTcy7umsiiUdDgMX4PFDHD5ut+O
	MIskepftcnVRRrUQouESRwfZDo
X-Received: by 2002:a05:600c:6287:b0:4bd:9759:e14 with SMTP id 5b1f17b1804b1-4bdcf85c5cdmr328887835e9.4.1798479239928;
        Mon, 28 Dec 2026 09:33:59 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::1031])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm524457655e9.10.2026.12.28.09.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:33:59 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: andreas@kemnade.info,
	Lee Jones <lee@kernel.org>
Cc: Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Helge Deller <deller@gmx.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	junjie.cao@linux.dev,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 2/4] video: backlight: Add Awinic AW99703
Date: Mon, 28 Dec 2026 18:33:55 +0100
Message-ID: <20261228173355.56119-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216153239.4107a2ef@kemnade.info>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info> <20261202-bl-aw99703-upstr-v2-2-cc41570c0404@kemnade.info> <179681574315.43862.5332645907446183833@kernel.org> <20261216153239.4107a2ef@kemnade.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_093402_517667_32D0F1EA 
X-CRM114-Status: GOOD (  16.06  )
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 15:32:39 +0100, Andreas Kemnade wrote:
> hmm, it is defined in patch 1. I cannot reproduce it. Did something on your
> end mess up with the parallel submission of two drivers for the same chip?
>
> In general before doing anything else, do your review comments indicate that
> you are fine with having two separate drivers for AW99703/6? Looking at the
> diffstat for adding AW99703 support to the AW99706 deos not look like much
> similarity.

Some context for Lee, since the two series were never linked on this
thread: I posted a separate AW99703 driver in October [1], and Daniel
asked for it to be folded into aw99706 instead [2]. The result is v2 of
"backlight: aw99706: Add Awinic AW99703 support" [3], which Andreas
tested on the Kobo Clara 2e and gave his Tested-by for. Both series add
the same compatible and the same awinic,aw99703.yaml.

Andreas is right that the register maps indeed have little in common, which is
why most of the AW99703 part is per-chip data. What the two chips share
is the rest: probe, HWEN and supply handling, DT parsing, the brightness
write and the enable logic, and the fixes that go with them (the chip ID
read before HWEN, the initial state fix Andreas sent).

Lee, Daniel: please tell which way  you want it, and Andreas and I will settle on one series.

[1] https://lore.kernel.org/all/20261016162912.64581-1-lukapanio@gmail.com/
[2] https://lore.kernel.org/all/atX2Sf4GJNFYq2ZY@aspen.lan/
[3] https://lore.kernel.org/all/20261205005118.884885-1-lukapanio@gmail.com/

Thanks,
Luka

