Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B584B606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 16:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H4Hsgrw5;
	dkim=pass (2048-bit key) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=YxUq67U1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aszhETH5IiMZRHiM/OgpubJ6Qgi/oxnxZFiG3YAg0+M=; b=H4Hsgrw5nIZS/HoPMe3AO6kXxF
	1lS3apyOYVUQMrf4swz1PrvmSLxHb7x7n/rWARlWdmGEcDghOrBsZPUtrqPG6TLHeefJ/58H12IM9
	vhyefN9Llkvc3dRkpbBY27O1pcF75RI5EvSOoDKjCzvTVaMGWCruEQ7CkekJ9DV76l9N6VwlhO/CJ
	HgWxkG0W7LxAMFNLfAba53sEWnrAN+nLiJczfHRQd66bMKiRWn4pJUWsTAEFf+MUXQOygdLCD21KX
	QUKrXT6Pi/Y6mFY0+SENVM9k4JQSNCzlqClld5Xasz4l1kNrFKCZIPblJeTmwEzCWv7UTs93OYswe
	t+6c5t1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhf2-00000002ED0-21Qc;
	Sun, 29 Nov 2026 16:21:56 +0000
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhf0-00000002ECT-1C5S
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 16:21:55 +0000
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so787578a91.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 08:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1795969313; x=1796574113; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aszhETH5IiMZRHiM/OgpubJ6Qgi/oxnxZFiG3YAg0+M=;
        b=YxUq67U1ieB4ihOELNtnsaSKudoQYTnPXuMJHi8SF/INfq9hPmd5tz62/TTPDwcvzI
         BFuNU1hGJNr48oCpjz+qnmPsvjkJw4MjNvlo43y4W21LmoqPsnc35ZkesMab3OyDQl+V
         sd0B9ZDRi+BxWu53LHiLK3mJJPxuQJFE/Yg7ZnuA8qmIxlfvCADyI9rRZK00sIliNcMH
         TUUn1NayV1gGj4LHGQD46acAQ0TPep9z5SbtyvOr6UMVy9aMy+trPl9tXv7n9u5HcHoG
         xMFTVyineunw4vG+095PSocAVB8gvz8n6dauhbnNlaBqhya6B/Odt8yzBBVTQO+w8GcH
         k+Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795969313; x=1796574113;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aszhETH5IiMZRHiM/OgpubJ6Qgi/oxnxZFiG3YAg0+M=;
        b=U7XQJGB1GJzQOjNdvvRZgBeyQfNENVFRyTgf8ydPv2VwUBjlJHv4o9sbhS1OeCuMan
         oCGM/uTzcoxusuke4mRM8G8NGgpgNAm5Jv4wVWjXuH4nGUzlPBRSJzSblq4cY1IXvp5p
         nTzmbfjFFVsmeLDjAL1rxqbiiz5gvb7PncLNjtBENgdOd17qFEznU6ZcXrjXp8liRP3v
         X/fL8EESBR408xI/+CC+sFCqF2oa7jdXiJD1t3s2CizfHHU5eK/nj10LCoN09XtdiYBt
         7/jNWmch64XpvAnrKYyYuyVkmREoWDl8eF9Uh9wFyDgflhthWoU+ERYfpSAiUI0NK2AH
         gKjA==
X-Forwarded-Encrypted: i=1; AL+hErGOTSNTpApv3rTrtkpix+gwTdmpR/EnMtS2qDi12HI038VfqKPyzpaPl340zTH3IExht4hnnuSwtN4+CI/nOKMc@lists.infradead.org
X-Gm-Message-State: APuU4Z+4oX05KxVZNwrrWk1A9+ZJa/yo7hKcNgrfm731NHCFBWCg8Ss7
	h9/rdZFEkMqShcVKaVT9tbE2DrlDygPwT/CHW79SujxQiKcjPs3pY1jmGXRaVuJ7Rk2B
X-Gm-Gg: AZFdTZeHooujAUxK7/gsz+A1HtHgFoe44wXCzmq3A2HC6slcDrPob5uumuz2AZJncT3
	T6T3LpgFuiB1PHcXggl/mrrl/rN9MA0t80VXcYC9BFXx2Wn1Cz8cbWfj672n/0pESizV9L+bxdn
	zf3t+J9HPUGAx+bEI1oS5miSITphC/5ImYqvhuWHCFwexT6oQJP/4wAkhBmP+Tl9Cvhl9uMpg05
	wjuSIye7gCmXmS+vGPrrmyRKKIq9cvmdcYns1BKIyb/3yLIpxzjV3VKAFGUGU+dY+AgM3BvWYTV
	cF1VOZgDtCPHeXpDkLW4csQYjNHGxaB8kBUsot+8OKZ/IinBDV+Ox71GBbJ8W1IFnQirwYZnRIr
	mu73fLlLKt8dotG/Ynxecv6MWlVzZcBVXIB7sLtB7lTD7/V375xM9atXdRSF/u+tmnRZh2wAuDI
	BP6vplg+xzP374qeuQ3kyn4KGJTf/AJuWCoSImK6HiSCVkQQUgPf81v6Iwcs0OBcqaxsyjRfHNo
	LO/UjoOmiu7mbljBg1pa/xIHYphuqofpdVj48nBYjp+aLqf8PB6N8SofKB1ilgGe6rPPQIOcrPh
	Gf07ia3SB8w6ts42lFMevfPB6KMhAWvgCKp11zWd48pm5lXUQ3Zv5WAUjZJ6RQ==
X-Received: by 2002:a17:90b:134e:b0:3ac:9a5e:9ce7 with SMTP id 98e67ed59e1d1-3b41c96764dmr31787118a91.49.1795969313397;
        Sun, 29 Nov 2026 08:21:53 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b792474sm23367352a91.3.2026.11.29.08.21.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:21:52 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>
Subject: [PATCH] dt-bindings: nvmem: SID: Add binding for A733 SID controller
Date: Sun, 29 Nov 2026 23:21:36 +0700
Message-Id: <20261129162136.4157306-1-tien.nguyenminh@embeddedlinux.blog>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_082154_365625_36A1D5B1 
X-CRM114-Status: GOOD (  10.39  )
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

The SID controller of the Allwinner A733 is compatible with the A64 one:
the eFuse values start at offset 0x200, and the fields in use (the chip
ID, the CPU speed bin and the UFS calibration words) all lie within the
256 bytes the A64 variant exposes.

Add the A733 to the SoCs that use allwinner,sun50i-a64-sid as a fallback.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---

Notes:
    Checked on an Orange Pi Zero 3W (A733): the chip ID read at offset
    0x200 gives the same serial number as the vendor kernel, and every
    non-zero eFuse byte lies between 0x200 and 0x2bf. The vendor's eFuse
    map puts the chip ID (0x200), the speed bin (0x24c) and the UFS
    calibration words (0x260, 0x264) in that range.
    
    The node will follow on top of the A733 .dtsi under review:
    https://lore.kernel.org/all/20261126-a733-cubie-a7s-dt-v6-0@gmail.com/

 .../devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml b/Documentation/devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml
index f67470b8a..52de91285 100644
--- a/Documentation/devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml
+++ b/Documentation/devicetree/bindings/nvmem/allwinner,sun4i-a10-sid.yaml
@@ -28,6 +28,7 @@ properties:
               - allwinner,sun50i-a100-sid
               - allwinner,sun50i-h616-sid
               - allwinner,sun55i-a523-sid
+              - allwinner,sun60i-a733-sid
           - const: allwinner,sun50i-a64-sid
       - const: allwinner,sun50i-h5-sid
       - const: allwinner,sun50i-h6-sid

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1


