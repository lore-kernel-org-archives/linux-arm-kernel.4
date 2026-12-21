Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41211606A332
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 09:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R4qq53Yy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=p9wzWYXc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhgyttvA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=; b=R4qq53Yy3tn5qz
	6wnjgmGaJ3rdaEarrR7+rtuBXK8YN7/BMaIRxkr42wKGzzpwkLA1rcsTIFz5EZ33CF5UYrCCwVZcE
	ZrD3sIrwjG/6x3H5aYwXejXTlrVSMYnuzjUI+J8kebFzGfgzXLaJ+6nBh4Zj3ILMUhZD9oby1kIjg
	JX35pnCTHgsJB9NcbisPReKrSsMB3bgVx7Wu3AXm9EqjhnyfI6Hm+lX2srJnWJVnu1Ca2wLLq2Cph
	sy6QzPyZ4Y430BWPDdwUV7T/gy/iJ6r5R2geSMZMTDK9ZNGWzq9dbHaIGRiKQDkU4hL939Jr+Vmgq
	iinlbyb78bdnuv42IArw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZVA-00000007Z4o-2qYx;
	Mon, 21 Dec 2026 09:16:16 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUs-00000007Ykx-0FeH
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 21 Dec 2026 09:15:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=; b=p9wzWYXcY5SkbX8/blHXCvCxHt
	7aHxKJtH0244OfeNw44ylCTSBuNV5cTCs47Mvq7ucsX+Tmi4d+7xX6jS1+fEQK7Qji3oKTMdo0TqI
	XUkBp3T+EtL891k+H8gZMCAQ+pvX0MpVKxqE0uG7gf3Gi5TgPsr5m26HdTSuBVoCCgBZjM6RJeTtx
	qoDKUn2w9OC8+IJeXjtMAO6M1H8JH5QXVNzt4CQmCbtlZFQWvw3Dhh71sJvGe75jZLedbnmz3fjAw
	TGaN6rZ4uACylnVeR1h3rg2/frj8XjAKBG6vGYqiI/fBk6pjYfs5A3NaaAufXkb8IwxR1lwMZaYhX
	tW1X+WDQ==;
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUo-00000009yQ7-3TJ4
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 09:15:57 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so729452f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 01:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844553; x=1798449353; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=;
        b=WhgyttvAUoY8bClQCGDfFa2Vr3fcNwvO/WhEaix6L6Zj9N5I4ao9XE4QHv2b2SP5Q/
         Keuhupc/8x/OBnsOhDYVH+LVpC6eoQoDk0JU3Td++WuiWBOaEz4Ws/BUmue/UVkk0g0G
         MvZeXUbHxIjzUhB+CRR9SK4bWXFXxQLFY+zjJcHFzch+kcrUga+mUMjZspZsuthwvogy
         nqPVKGkSZwgRDuISeLpjKwBvMM2ExPR99q2ImkRWifDKU6cgH+Ooi0+mltTL1J44I47F
         x2jK1vmhub0cdnYzvyL/vhoSWKjqXTSOFOfK78vqNd4o4F2gie9TtGf67Lx5lWc9T4fx
         JHvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844553; x=1798449353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=;
        b=OEBl+oX5QZVmfN5Y5k9mBC1nEww6jRIau2ZVoRo1ORl4lkQVPQ60Mw2FdgVLh3tOuS
         hdGX0HF80vgu+VwKTPZft+2tN68FwkR6LQ4QJXd9I104+U6Ra5aUWLU2AYwra3vPqtf0
         m7d/TnhamiFtSngLC36AO8TFcM2LSQi8T5nlILKhexz6kFNNkTT6UFD1g6CO207eclBQ
         SLH8B2DPGKjUA6TdOl2W654e5p43/Xvz4nokZPJZ+pn1YCgLtE6RUP99fVJHqGOPcZnr
         Rq8TY6Ma6Gv9ueT1tIW4ZwWOl0ErLXWIPNvg19MAumv6rQar+lcYLf7pbZ1Hv8PcXg0q
         VOdw==
X-Forwarded-Encrypted: i=1; AL+hErEFk5yaZi5RG5rDbj6y7Jzi4XF56wqV2p7Md/dSO3Wy65ciMcentLP1f2cPj814PAlTT7fg9pwX6TXP5x/GQP0G@lists.infradead.org
X-Gm-Message-State: AB4q+uGdiGEKvbX/whLUFARUL0QRd1aC6bd0VmOIiLWrqIkfhAFUV3s+
	oK2lwMCG0kyZ3LVwTG62MnzjVrFWmm3tNc0lHmc27xzav998y6dQ7OX/
X-Gm-Gg: AZFdTZdo/qA830stPbRrznrLeH1k/yMwFXUK2JFNbXIxZUMI3SyQY9PBIB6DqY1QvZz
	zJgQ3aQNcQpwF05jbwr2GPmVeWSl9H7b3HwMhITWLE1901zdjaH2UIKLg7sstXo/mMjAlsSbqeH
	F4ALIoE3cdzZQI6uolG+Z0ntYLTFjV2TFIJp8//kJYL/e1TuLYyOsAvVbpjh7bKhkqlIgHWJBgc
	AfUQ7rwhtJcVsLepeFE9+ED6MEEbSPx+XF4ucqy9asalo0TvzqXLFTNPPM7B6TgvuO/JQxW330u
	0qvLtGt2D6LS0woz7ocQ4MqT3PlGjlKIrhk/zDXaYoz/BcQe2SLm61tPiW6sqI8TvEAT+t2pYkg
	Ov3+B1tSUtPC2U/OeKh9EEu4raWsHmsh/eKKBgTAgYFyddoOUeY20xpFSjgHMCHh5el1ajDuFpa
	CYmDQsmYK8mKqS5uGpmwP28h5ncOizPIg/ygdHmpOsFVa6LRCa5F9EnSK5T34ZdDEbvg6X7UXXr
	HnqNKRRGu/tB6pOqE+YmAQxJCnFg6AmvnHGvFTR0T+8nergQ12B+WiaejWcPDgbSkrCnOCOIgU0
	PWIsSRWoR8dEiPpzUYYo8h1pkfwZO6eMDPxLkgnwkCrlMa7V06kOkZkKAUapfVz8hDsE6i/Byxf
	O88qF5bgbMdA247PaqImOdA3NoNMWDGiPeLiPmZtaoQ==
X-Received: by 2002:a05:6000:1ccf:b0:4e8:eba7:5058 with SMTP id ffacd0b85a97d-4ee522165d2mr11533443f8f.9.1797844553513;
        Mon, 21 Dec 2026 01:15:53 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:53 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 04/05] dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu compatible
Date: Mon, 21 Dec 2026 10:15:48 +0100
Message-Id: <20261221091549.17221-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091549.17221-1-midgy971@gmail.com>
References: <20261221091549.17221-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_091555_219957_F2AEF7C5 
X-CRM114-Status: GOOD (  10.45  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The NPU's MMU is not the same revision as the other RK356x MMUs: per
Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and
work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).

So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu, and
add it to the rockchip,iommu binding.  Leave rockchip,rk3568-iommu
untouched: RK3576/RK3588 DT nodes list it as a fallback compatible and
must keep the plain v2 behavior.  (The ISP MMU has the same limitation
and can use the new compatible when its DT node is added.)

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
index 6ce41d11f..2c275d59d 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -23,6 +23,9 @@ properties:
       - enum:
           - rockchip,iommu
           - rockchip,rk3568-iommu
+          # NPU/ISP MMUs are an earlier revision whose page walkers fetch
+          # DTE/PT through a 32-bit bus (see rk3568-npu-iommu in the driver)
+          - rockchip,rk3568-npu-iommu
       - items:
           - enum:
               - rockchip,rk3576-iommu
-- 
2.39.5


