Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46BE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wkz40l/C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=fFLzUSJw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JoU56txH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=; b=Wkz40l/Cn9AwuL
	RVmcyTwwOca3akujNAfDkNY/YNT4a0PzivpmzXfzdH8O4fG/QMlkJjtESqCQTpk5DE0h8eA6Nt6RK
	UECnBOe6RBcCIkWDzgc1f1kDDXnY1CKlQxeD5mFYdcHCMB6nnk8r2ObXaC1Uca1SUUcULzdM5Jb5J
	R6ZSxoWs4f4s3oo7noAynTjZNwhIB9ZutFjEpCqRCFx2MCADvV6Fu3g8OS2qDSk/VT7Exnq6OU+x8
	3TvBzYO6HjS7SSB+IjHfL5rrbywxJSA/GgRrfxJ741JYCKeTAyE8eH1TdKXaHjRcI8Alx5+PrIS8e
	xczIR1wwWhpR3P19iPrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc2S-00000007uag-0SWQ;
	Mon, 21 Dec 2026 11:58:48 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc16-00000007tHX-3aFQ
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 21 Dec 2026 11:57:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=; b=fFLzUSJwd5m/TO72A1ykaS3Sl0
	zJyB7lYY6gxMFfUvlY8B/3R98FeD9/I74XKPYS5Y5KWiDUfWfVwD7PQSX898N/oObDwKlt0yAy4Vh
	tTZpyhT+4W5Pz4cdYf80O8ahPJm6qEx4fwwiUGQJKmifQV8OXrq2aKGfgS4dmBq6+1YloaRITxusX
	3/pWHYKW2pjD6K6c3axmoD6TpdMY+NSpSU6Bg9WUd78DuFPm2lMa8YHR3BFrbw6y3lDEDV7uofZYi
	4I31RxzJH9XcVbK6DN+LVMLgoXmug4QBa2r/PrcqYJvZr8dUUjKETwisd1pjhIKLq6pY4NrTqe/tZ
	iBGgJG1g==;
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc12-0000000AQ9p-3If2
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:23 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so38843225e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 03:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854239; x=1798459039; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=;
        b=JoU56txH/b4fxbmVmjeSzglpJAo4rM7OtTgcWmYoztt5foEatSi43eJmJZfSKqUVBf
         tOfJ7+5OSTNxG1jewxhd2/x90gMzxYOeMVDm7ttlRJLD06JeZbrUHxv6tXdzRVBSGSiY
         17Yy6mJq1tBP98omXXWumk9Hu30O3nKd0exlVx5eI7ZVKMQ13agkP2/V8f1IcUGS0BBb
         KD6e9ajwBbZPjfKffOAum9vs4it/ulG7e2t8V1/xUe9HMdD29BsAfhJbkEdxTm4b7GO+
         qUneEY4jpAZMhnHGoJZHDvTWbwvVldZ60QIpK6hM1OwtDvJh7JAa+4SUUZrCJMrKlBTQ
         U1yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854239; x=1798459039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q9haNP3VDd1MwdtjEk7EvPtIJdBuItsOe1ARZzBl0ww=;
        b=ckCU75e/QEd/0BjIdsIkDVaFca3ytfrf+fu50ls76Mcs0SqIo5eYe0nid2GVgR+y+Q
         RHNi47xSKZdruTLwMg1gTp1v+/HZ9eVF0rdqDc48QGm6c1vXY9J3tS6cx6Cb9mXaxWRw
         QmNHlaMd/HzTh360EPCFCcBlWG1X+bWo7v2Zllas9dv3MzrLYYpu62SsiG4MS2OUU9zA
         8qg3ciIZLxhy9K4rwIdLXMbS0Js8L/s9i/iBUFsmOArEqAXoquQBHdiKxdg0Y2VhIO/o
         oSpGjOmYc2QYXBzkb56kvtGtyaFI8W643m+jikNq8kC+AhohCOXB+7debqiSt23/usGR
         Iq7g==
X-Forwarded-Encrypted: i=1; AL+hErH1taQ8ezknosKVLcPZPU55vdIgPszSWh3ATp/haBigOBrGGFjL/SPrUNAWfFgbV5J3B2Qja8F0M+kkrd601b0o@lists.infradead.org
X-Gm-Message-State: AB4q+uEd0XaUByKsfalWeWREjbBP3liBjh3+XS1t1BFQVwq+HojDsELF
	23FWTo3w2yf9Ux1VZGDdr38Pp7/YFlbkmLigFBGa3VtWoKmmC9QaeTTV
X-Gm-Gg: AZFdTZcBDF3HTl7uF9HL0qViBOVs+rlWYERG4zYE9GR2awf9v6R8MuFRmD4MnLju7yp
	y3FNl3GUiMuWca9DjdkckeQBsDCmBgraSvjW/jD9ocJTiEkXbN2drqJ2ha7d9DAxbGUMrFPStnW
	tMCfpZies7whtJfeLPLw1BFpFNQXZOMyXB55tRAXvlOolt1jNxGcWIFP8n3wZoygQQojmQs1lJZ
	zePQyJB7anxatwKbHBXM4gXawMuaXt3je88LgIfDwo1mVC5f5tqg0vAUso/v6bUpP6Yjhl0ATRJ
	gMtcCgGoN3gVkcBSxWoyHm8BVxfoEwgm/hsIBKnXnlOpcYB9KTDka0+ZYjvq6rJDdj2RuncOhN2
	MS/OhB0yQIk9zmxPNGMJ71PhR1ON5lbD6mvEbgq7l+lc0991d5NBDckK46gBYeP34U2UBYt/2Hx
	ojLaTqe0u9yde/lui+ICwwE/fyyO0ss6fU8dINuH+LL7IZpgUMD36m+qTC2xGGtbwp2WrFjt802
	5sd/IchV09Sf1wcS9zFE5CiUyLFTMPbVhDfJJVeyiZszTCJb9NR1JIDSjPA3ACgmT+KmZx84cqo
	mW4omdQlcbBz6t072ssRLUcBtExt66Anb+SQ7vrBmTEKhH/0nx1WPc63w3rlllHRIVJhAOPY3Zh
	sP4ZSBzpNR8nL+TA20jNhNI7WjWBshO/A1ke3F2ZIKQ==
X-Received: by 2002:a05:600c:8b56:b0:4bd:46dd:e66e with SMTP id 5b1f17b1804b1-4bdb24f090dmr120999765e9.1.1797854239457;
        Mon, 21 Dec 2026 03:57:19 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm210194635e9.11.2026.12.21.03.57.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:19 -0800 (PST)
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
Subject: [PATCH v11 04/05] dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu compatible
Date: Mon, 21 Dec 2026 12:57:13 +0100
Message-Id: <20261221115714.99826-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115714.99826-1-midgy971@gmail.com>
References: <20261221115714.99826-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_115721_129131_432DB9F1 
X-CRM114-Status: GOOD (  11.69  )
X-Spam-Score: 0.1 (/)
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


