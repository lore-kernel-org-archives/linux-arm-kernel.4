Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15FDC606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 07:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HqkSW6jQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFxd6qy6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5nMGWLXhYXU4n4MVS8Fw4xC/eL4sOZ2rNhvQOYBaXlM=; b=HqkSW6jQDWdzK5mYyBzXv1DP3w
	QFYLObyQY6atx6pgTtL7iF5K2gGJvyTUoEC0Ls9Qg2xPvZPc0lgAsKNOgU6swpeTLCaculJw5QDOS
	VL03lzbKpdcabtn4DSiFcrrFS/FK7rOmaiblptly9/OAhiJRLxHxVamvpK8ckp01gVJ/PdOUgqG4b
	TfMJnQ0JdLB1Ppyc2IcNRFpwEF7fQxxWDnnbXXzzrzaD5rSqXnnKhOHvk9i5Nd2Nmguevv1VOXPKX
	d3HiKZkcbGl3SY0rA6ofrxsOdqx4j/dChirBsSos031c9dYgnnjuI/RAR/XTbpecLpULDkOhMXyu4
	4rYwNgCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjXWU-00000000yco-3hfz;
	Fri, 01 Jan 2027 07:58:02 +0000
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjXWS-00000000ycS-1UPi
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 07:58:01 +0000
Received: by mail-lj1-x22e.google.com with SMTP id 38308e7fff4ca-3c3a4fd233bso68451571fa.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 23:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790278; x=1799395078; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5nMGWLXhYXU4n4MVS8Fw4xC/eL4sOZ2rNhvQOYBaXlM=;
        b=pFxd6qy63dX3i1ZBovRxFgXdg8GZnQ0B6hKKn1DXes7f5eZLYC3NUTUpwiHk/ry/b9
         EDy4iI1UI1PEil/lFWzwn8GyZQ4f9ZD6vgmc8EJ0c5XZGUlKHDaVj1pLVEAdknxDkSTw
         UB0ydfCOPEPbokhR8o51SZWC2866CQXLpihskZXMEZ/R20OUXISQ+mnwlzY7iaf65+6V
         ECIwU6RbDhZ8OmFoWzua4n+x7rfI7iWTUAIN0KLHcSDQB/lPtL4ivPhWeQl0Ai9mVl0Q
         4HOo9D+IIpG+HrG/W9IUK1PmUJ7flGlEr6Hxs2LUhhwAC42qPtjEaSPxmouFMx2CMasG
         Wezw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790278; x=1799395078;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5nMGWLXhYXU4n4MVS8Fw4xC/eL4sOZ2rNhvQOYBaXlM=;
        b=iWpiN63wxJ2xtOMyAtWk8hIEYETGMjRqyAeXAk0a1nVuPzWlHp5B8Br3UEx5mlBi03
         QT/+l+zn+wmF9ddlibsW16FP5fipZnRPgEHUQtz6UiC1xB3c2Xbyu2EV9ZW4iJE4cYUo
         oASD+2pgGZUctAc1A0UC4xIzMg1L09PbkmfsDOUpstF72qOTey1H7a5dm/4PhLcH1kUi
         ws4VhE/XbVAi10t3zKKXIJ9gVQVzMNF/Zo7X9f/3b89oxBljP8+WSPpT6Tsh+xt+uObs
         WGRjXVZPQGghVP4y+tH0xHiihZtFhjSRbr3C0w5T++0wyCuZWsCP9ee+7apmO/zBBmUY
         hYsQ==
X-Forwarded-Encrypted: i=1; AL+hErHvwjj1tmG29I8na83Qtw/3GrP6DYEomLqaNjLL/f570PO6nzSUPPeJv2Eot4Isye0SuRFOZ9dzsdpcLDVVCwCE@lists.infradead.org
X-Gm-Message-State: AB4q+uG9OAV+RM1TuT+Sx0V6KUW7jLNGWsMqlUXg+cp+rzWBLCQQm58T
	qlAxeqfcDqz5XGZ7N+JZpRwtOaTuGB08Q3n9961ygqRzlMkuNrprOEHB
X-Gm-Gg: AZFdTZerwzmDBQr4cXnjKKYEBdLiAKOysfaVcQXS3vh95uiOK1JJa8cnsbffA2TSOE6
	ogXpi7iUf/+GRoiWRQsPnBmbxVUZktUgAEWGtyVOoBtrLzG4OGiOq3gA8jsL1cD6amOz44hzo/V
	5IN7HdHErsdd3WC52Qg4NeeRC8iDfNACtcrLGOVobnnf10Z9bmv2IxX1w2HVed7m98uS0gi0tqA
	yK7T7EIuKmjpXGu1CVoFjhCGJvu7DG8IdZrj4luBz9ZDlFZ+z/Jinmm8rpXg2gH/+l07jZqD4m2
	PI2S2eJNkUhivC+3SlPGK4Dp5NJIIAtYEUqh/kdsQ6Vx7Nja83RT4lmr+7Dxx9E1CwjCpFuzGEh
	Mei9qsMWmERQOQQU0aeu9NmMWhXO0Yjkba1ufJJOxJ3nng4jV9oqlLtm+QmHuC7CyoZgojgsVka
	ptW++XBLFGROdnTf3tGs/Vo0pYUhMn4rfgJ1vxLpGQhpv0Cquh9Ud6S47o4FcDEJkEyGbQuvX+A
	ZaGAU6176N6DIFtXWDdMN1KZOKmzpVdDEg0sFq6luFiDsrE/hctxr7IiqB1+raG3TUkNaemWPvS
	OLwBoueowk+nFebq4szgnANYr4EqYtyGxptuxI9nNNC4/Ki8EfQ=
X-Received: by 2002:a05:6512:3f0e:b0:5c0:c5e:3d7 with SMTP id 2adb3069b0e04-5c74e414151mr2622009e87.52.1798790278054;
        Thu, 31 Dec 2026 23:57:58 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.57.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:57:57 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-i2c@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] i2c: sun6i-p2wi: unregister clients before asserting reset
Date: Fri,  1 Jan 2027 11:45:56 +0400
Message-Id: <20270101074556.198-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_235800_403838_98BB9423 
X-CRM114-Status: UNSURE (   9.33  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the A31 Hummingbird, the P2WI bus carries an AXP221 whose ADC child
writes PMIC registers during removal. p2wi_remove() currently asserts
controller reset before i2c_del_adapter() unregisters that child. Its
final transfer can then fail to complete, leaving the wait blocked.

Unregister the adapter and its clients before asserting reset.

AI helped review and draft the changes. QEMU/KUnit checked the order
with synthetic reset and bus responses, not A31 timing.

Fixes: 3e833490fae5 ("i2c: sunxi: add P2WI (Push/Pull 2 Wire Interface) controller support")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM32 sunxi_defconfig object and A31 Hummingbird DTB;
QEMU/KUnit I2C-core teardown with synthetic reset/SMBus responses. No
A31 board test.

diff --git a/drivers/i2c/busses/i2c-sun6i-p2wi.c b/drivers/i2c/busses/i2c-sun6i-p2wi.c
index cf150dc77267..10f7a83cab48 100644
--- a/drivers/i2c/busses/i2c-sun6i-p2wi.c
+++ b/drivers/i2c/busses/i2c-sun6i-p2wi.c
@@ -296,8 +296,8 @@ static void p2wi_remove(struct platform_device *dev)
 {
 	struct p2wi *p2wi = platform_get_drvdata(dev);
 
-	reset_control_assert(p2wi->rstc);
 	i2c_del_adapter(&p2wi->adapter);
+	reset_control_assert(p2wi->rstc);
 }
 
 static struct platform_driver p2wi_driver = {


