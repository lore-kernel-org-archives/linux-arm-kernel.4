Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06DC2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 02:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wa2VTDt1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BkiIvwSR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9WlGC0WhG8ieJ8CaFYaJRb42rnKEg26aZY2ssOGcvlo=; b=Wa2VTDt1feUNU8rlEZJyiH2vJO
	IR5z0O/NEEFJ4zn9tnmiPWzI3lJSEeqyRqEzgcUvHJFN8p+y/I+UbUIjrNaETpIJNmbs0cvvWBM6L
	WsR42VsAkhKutZ4dHF2ZXACgIcMlUFMg/lkV1RBu3o+MKjdymqxzPF7vL5PaLIlKlSJdHBelIItmh
	t1MRdOJG0E3T/Y0Gs82bim28PHfjDuFdqNqmzXQNpZh7k2p2qTl40ciAAMsgN1wyS24rzKUh7Th84
	K4bWS8o+Rgv97NVVIkJb3CoVjOBUZ+4wYwzl/R6ltdn3AmHFBbpOkHebnN/jxvkkcbW31Qu2FumTw
	RzZNQImQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdePu-0000000C4s5-1fVh;
	Wed, 16 Dec 2026 02:06:54 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdePr-0000000C4rB-2Sk4
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 02:06:53 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38a456f1491so3715517eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 18:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386810; x=1797991610; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9WlGC0WhG8ieJ8CaFYaJRb42rnKEg26aZY2ssOGcvlo=;
        b=BkiIvwSRzlcEY/zCgJsI9FAOQJr2POilyO4IK7MtwFRotZnGS7J3bL0H/wufKoCCGT
         K6fpEgQtDGm8FcTdwOlw6vXGdPCJLg1uCCd3FBSDR4MjHbjX8rtZvpQ+fKFzkHYgOu8l
         3hFUGzdGtEZtqutTDQKpeGm2Mx1WxsTetOg6F1EFcoX0QutAJEPBoNpM75p6zL/d9/uR
         oTnh6kA3LOngzNZc+nx/ClSxTOm/vqdZHfygihpk8tTXiRglcq7tktu3wKXt+8bJ+FyH
         w9vAyhF1yMsYvi7KA4jA3GUuBiNt/uGfHcbo4asM7JzUBzH6viUlKLCun1Hqt2U4GioO
         mQDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386810; x=1797991610;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9WlGC0WhG8ieJ8CaFYaJRb42rnKEg26aZY2ssOGcvlo=;
        b=ExZyQYIdqyZloy/+hhBvHyL0G2zFwsZMBdQcOzGi0N+VyuaB1ivb35Qh+nF4F/5thv
         SyzySX11xluZ42l/X9uxpkvXAlo65twuO2NLgWtYivz3XTKiYDqsy7hcKvzpqs4RTXFF
         ML6dmM7jKPMSzgtbSgRNJcYDxfNdiThcOPaaOd655DDsvtCT4WKPRJXeQnHz4T3vbwEv
         etjvpMbsMHvw+NhYorzs/wqvpCOklSGdq6oJmi6AuUioXiIxKwaiPm/6T8PpTN0ptWJe
         Clsjr0IqVBV6CX3uRnOw46LuMbP+5J5fj5EgecyuP39W443YGs50yzwaPuNKjO226Lx5
         Wxag==
X-Gm-Message-State: AB4q+uG1CWl5cO3cLQ3Zofj0S3dTj2LbGPgbGGmIcHuO7T7stWgCM+UU
	3U4djw/yrC5UVfA/u/e3e+K3Ss0PBxSuPfuvOczccJwFc+E+6AGCRztJhkHvtQ==
X-Gm-Gg: AZFdTZd+RICkMBusGilt/ERaGV4NFf729G7taTmxtlt07nGKnLaWqzntSUxlcH4zv7K
	LFTpuWJ30phtShgCfyBX9ACNZK2Ak7MBQiR8DqXYvWK3ZZQGEbVaJpYiFRKGas+/Vxuit8EbtFi
	+bW2D/sOCmCPAD9wdewVaILa01PHZSzLj4/qM2BtCs5+G7ecf+9Pn1BirOT8FdipKT9NLci3+Qf
	/cEtsCQhx8nSmyASmiPsJ0Ua0H2Kba7fxdCRZnXMHzqaXhJbaQS1VuJrV35zSsLtOVu0PQIbolG
	O9lhyhZ7Oo48VsanJ2jNhrnlj8HObYgHTMLUTdLcnb+VAXh1X/1R+G52ebmcEkTxM128i0zQccy
	pIZ+j7AMsK0DGLPQjC0Tmp9xpXuCzsBmNdGuGiXVp8OQSqJySUDUUIAIfFr/f0ftNIJQCmk564A
	Pbz4KYJKu6zLIDrRcKfKaZ/hHihVDB0mdluSFktJ4yGIyMe84C3GeqF90PCr6jKhlrdy+fQWazd
	g0s4HqofistNpZg3smsaoXzKMxNqMdU/ICrLPMRh27fucZZU3lttmNTzyy+waASTW+UZRjzji+r
	zMB1W5PL7yPgAxruYZvL5UPcnTyG+cM4iHhTxvigqOKGTaORUdb/ghDd2Q/kwcq+Ju2AUlpBLz+
	vMNMCvyuTeCu3c/IPB8YWZsvr1hNanGg8rD7bqRSRRXlij/OALmeO1/TvgcVK7wvaKAARnyURVQ
	P6jCZv2Wr8pG6QveQrCX3f818w4UQfU1LJYBLwbR/fa+3VYZYChGu3DfBN5Squ
X-Received: by 2002:a05:7300:50d:b0:38a:37a4:c403 with SMTP id 5a478bee46e88-38a545dce3dmr1908691eec.8.1797386809609;
        Tue, 15 Dec 2026 18:06:49 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm9500603eec.8.2026.12.15.18.06.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:06:49 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 0/2] pinctrl: armada-xp: fix and move MPP suspend/resume
Date: Tue, 15 Dec 2026 18:06:39 -0800
Message-ID: <20261216020641.12973-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_180651_629167_1CEB8B62 
X-CRM114-Status: GOOD (  10.68  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch 1 fixes the soc info lookup in the Armada XP MPP suspend/resume
callbacks. They read the driver data, which is the struct mvebu_pinctrl,
not the soc info. On the usual 32-bit split this makes nregs negative,
so the MPP registers have never been saved or restored.

Patch 2 moves the callbacks to the noirq phase, as was done for Armada
37xx. Today the pins are still muxed as reset left them when
resume_device_irqs() unmasks the GPIO interrupts. This came up in
review of a gpio-mvebu patch that moves its line configuration restore
to the noirq phase [1].

Changes in v2:
- Patch 1: reword the explanation: driver_data holds the struct
  mvebu_pinctrl set by mvebu_pinctrl_probe(), the soc info is in
  platform_data.
- Patch 2: spell out where the noirq ordering comes from (dpm_list
  follows registration order, of_platform_populate() registers in DT
  order, pin-ctrl@18000 precedes the gpio@181xx nodes) and that no
  device link enforces it.
- v1: https://lore.kernel.org/linux-gpio/20261214230321.327865-1-rosenp@gmail.com

Compile-tested on arm (multi_v7, W=1, with and without CONFIG_PM_SLEEP).
Not tested on hardware.

[1] https://lore.kernel.org/linux-gpio/20261214221310.98932-1-rosenp@gmail.com/

Rosen Penev (2):
  pinctrl: armada-xp: fix the soc info lookup in suspend/resume
  pinctrl: armada-xp: restore the MPP configuration in the noirq phase

 drivers/pinctrl/mvebu/pinctrl-armada-xp.c | 25 +++++++++++++++--------
 1 file changed, 16 insertions(+), 9 deletions(-)

-- 
2.56.1


