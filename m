Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14B9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 16:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3BTedaaq;
	dkim=pass (2048-bit key, unprotected) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=sOVEa9jp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:To:From:Reply-To:Cc:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GwNdv9cJBEkLrDRK4CbIapnfE31QypRITKO92oVmgJM=; b=3BTedaaqWXWZuqANWlyK1zNygE
	k4m3DeW67At1peoufq4OGoHrCuA3h3N6CDgfT+tvAA0MFAQCL408uOJ1CqI6GJmOUviFPlpp3cMtH
	+m1bNjgLQu4p1gqbu8vKJRqj7ujm6jdgLahG55oFoLSitkXi59gz9k9deNtKWfvOKtpvTJ0qWYlMY
	CyOTb1ugXz0+UptgMWwh5ctlglflUnTcRZ1TAE4NBQ7l1kG+onvYuObeAohQdA90PP42vDK4xCh3i
	whQtXAXJMoxYTTIuw7jKMS/TNALqAStgiKhfueH7RrIGI99ThOaWFm2vbtjvR2jhne47VbkNc1xnF
	AEdVeZOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlsu-0000000BqTU-2ypZ;
	Wed, 02 Dec 2026 15:04:40 +0000
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlss-0000000BqTC-2cLM
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 15:04:39 +0000
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f041f88577so71708765ad.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 07:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1796223878; x=1796828678; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GwNdv9cJBEkLrDRK4CbIapnfE31QypRITKO92oVmgJM=;
        b=sOVEa9jpjNckixulbl2eGs7jm+FL+Asqdh1KIaNnBcJf2uxVkMqjQ0v7BmZHVOABKL
         ypJ9xa6dRKMzdwg/VzbZRctqoLgDuB8rvb6QdhMFdLHMoN1XnJg3tvRCNSa39X1I2X1x
         OId2EocYRtGELv9u5hZsWmQHjYUtYQJF4nAbaHFiIoTZYsTIEO73+VN0AA2zjvQ/UfeD
         7yruXP/ZkpArWMMvptkaaAhMUH9Und0K/Xcdc+nAHjYDcRDVG8j2DcX6gQcDX6vSy9/T
         o9uFXQoPHhhaoO0+4VzTrAKZgNzqXGyp1WL9IReKu/TQ3tRVp2J1CmxcxdyRyxnEpATP
         T58Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223878; x=1796828678;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GwNdv9cJBEkLrDRK4CbIapnfE31QypRITKO92oVmgJM=;
        b=0zdLbhzQL2L5HXWbcX1ZAi1FT3QKOz5gZ94bU4s4eM9JIcrBUoMMTXZBVk4iJVXhwk
         4lclziC5NDbwUdnghCS78LhdIdrv32Q6d41I0zhXFLm9A7sltThXpJtEctiV5Lrz+iPp
         xSVjWbDQBYszwFFAlJYNWYDJuR5ctog/IcZBwTNsbfndWxIh79lj8nxnNVrDSHbxM3hX
         BbhQsVR2uFCiID/KVUPIB/Ilzx0Ih4cqcnQpJuQh+Me0z9zpYacFoBP3RS7VtyxHmpfV
         mJP3L7weEbv1z1eo+pKbo8b0V0qcA3hYrwStQKOTcV3pRyuW9z/o//atFA5Bg/OAER1X
         YoVw==
X-Forwarded-Encrypted: i=1; AL+hErFCObr/A90jEzBjRID3j8pzF5bVx4EYC8OaO1lIdA4AI8OOYvOKpuznepx7+OMrXoWMRGAynRodmBs60I9bcZB1@lists.infradead.org
X-Gm-Message-State: APuU4Z9AUt0OSDVvAH1mPsTGIMUlKo9IwRe7NMHNbMA/GgU9x3oR0rqQ
	pMkOpX6dmhjGGI2ew+N0Enu7i7bsSTog8+yObsIVAqKq+8UWSAd2bl8SgmYF7z5OFDuJF7z2geA
	0C+kd0Q==
X-Gm-Gg: AZFdTZcL00HRrB+h4LiH3VYgifAcBgHLOnfo2+Hc3sjxMsdHBSZAvYQYLPwbyFSwOj9
	bXeGZwb3Ixd8MkEfd9SoVaAng7gMy1QJ7CGO/B2Tdd/Ek+64gR6iXxpu873nHIEDBpyet1wATTM
	b3itJxvsaUtBmMp0hEx9cuibpIe/FlyFaprnQ/a3yfyDqX/2hBGFNbRkwHM/9uka3G11PJXjIHN
	e81kBDUCFc6zNYBvG/vHxW76ucfE7/D5VcFL2GUM9Uag4Npxqf6/q8oAOgoMEVn9VLWMsa+YrrM
	Ttjmr9yIXoU/raAAm3iAZoHWoPhGbKhNJuEBOo0aZaOvM9i8K0js3D86pH2nl3Ml1S/Wm/8p0RM
	NY0017/Sj+Tp00yprNLXzHh5PNPBunkI3uw5Pi7vE/71VTzzU5c7rK5aq3GQDdR4rCY2fdYhZt4
	cZRaCePwC1RCGLk5FVImd89E2ITgyDzpx8t7wbMjOum3OZuiXBfVyUPWV7gvDyQMBykG8YkUhsa
	Ux6P8DC3hP5sYNd2j+4jEr56CkGBqlvznmtRDPNMIetKyzjksAeuiltTIeHh4+9upxSbYXQ62Rl
	WbTwiArZYCN9c4gVWmsp0h9H+MnpEXipn8je4SA=
X-Received: by 2002:a17:902:d54f:b0:2ef:ed25:5150 with SMTP id d9443c01a7336-2f03f1a458emr426056795ad.26.1796223874606;
        Wed, 02 Dec 2026 07:04:34 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f191464sm209171745ad.1.2026.12.02.07.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:04:34 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] dt-bindings: leds: sun50i-a100: Add Allwinner A733 compatible
Date: Wed,  2 Dec 2026 22:04:26 +0700
Message-Id: <20261202150426.174248-1-tien.nguyenminh@embeddedlinux.blog>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_070438_671676_21EB63A1 
X-CRM114-Status: UNSURE (   8.53  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The A733 LED controller shares the A523 register interface and can use
the existing A100 driver. Add its compatible with the A100 fallback.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---
 .../devicetree/bindings/leds/allwinner,sun50i-a100-ledc.yaml     | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/leds/allwinner,sun50i-a100-ledc.yaml b/Documentation/devicetree/bindings/leds/allwinner,sun50i-a100-ledc.yaml
index 0b73fe5b6..626bf9b2f 100644
--- a/Documentation/devicetree/bindings/leds/allwinner,sun50i-a100-ledc.yaml
+++ b/Documentation/devicetree/bindings/leds/allwinner,sun50i-a100-ledc.yaml
@@ -22,6 +22,7 @@ properties:
               - allwinner,sun20i-d1-ledc
               - allwinner,sun50i-r329-ledc
               - allwinner,sun55i-a523-ledc
+              - allwinner,sun60i-a733-ledc
           - const: allwinner,sun50i-a100-ledc
 
   reg:

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1


