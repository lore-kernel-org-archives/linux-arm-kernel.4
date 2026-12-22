Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C1F606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 05:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WFRhYnkj;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=HS71J74u;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kmUr5Btt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JL3Qgy6Zdu9V5GN8HWvkTl1Wq1sYl2OXZMXf1JcFhGo=; b=WFRhYnkjOElgVH
	KnHWnGlBNG62Mbj+iDw25BEr39WLkJyKzqSiVffl6o3E0dL4JKSttinTZ3BcqBsRi2gkX0c7iItTd
	miVIsnCvGYsQPKFlGBwmSkHlHqeU3/Lm2h0q6WFGKojkI/N6AuP7YNDr6ARAQXudH4Frj6kanVCyG
	KhJa0Gus1CejbNZ8UQFGWKkZLuSwE4zvMII71sORo7SznPJtF5GKUSqPSj+Mwh1D4uo7rAS0L+W4d
	I/iAR9zTLm0/C6sUBrsbKMyRu/YGleDWnsZWWhuVj8Ww3YPTabyQD6OA0Xc39Yp4SiCQos3x/riq8
	g4hhzsRpIX83qCWR7MHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsSY-00000009kv3-30ek;
	Tue, 22 Dec 2026 05:30:50 +0000
Received: from fhigh-a8-smtp.messagingengine.com ([103.168.172.159])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsST-00000009krI-0WGu
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 05:30:46 +0000
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id A43FD140023F
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 00:30:43 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Tue, 22 Dec 2026 00:30:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1797917443; x=
	1798003843; bh=JL3Qgy6Zdu9V5GN8HWvkTl1Wq1sYl2OXZMXf1JcFhGo=; b=H
	S71J74ur5S0Qeq+D2wEmnMPCX7eRolqLvSHdVqaoGQfKZUrV6GMDr6VnWCg+LrBZ
	XwLynPso1EninXvkK3SSEiMSgau3S3UUTSI8B7mXeTQMgPq7bthW1s1+ay4ZcnY7
	aH4pJd/OI0JITTJg7iDua9aIH1Z9VevBI7OJTpyR7WsAgsdqS7GzWA4XAdatH1C4
	nJ2icYIvnHIsAwk8sNv9pEqu24lkcBRyzACoKdtyVOWNsuAQY179EoTkGDT+ZQrv
	VA8o1jestpD7nEckpWdWNd5NLaPWaaDbeqt44HIemSWRWKZkkCvpZXUehFd0WgJu
	FuiTTQmsoP4efnEGt2R2g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797917443; x=1798003843; bh=J
	L3Qgy6Zdu9V5GN8HWvkTl1Wq1sYl2OXZMXf1JcFhGo=; b=kmUr5BttDGlzJfcJT
	xHTCM3QyunxsRhzqKQZHrhVAahIoBacNvKWk0AxQYI0lfvGbDFXmGV110mYo2UKh
	Rbnqwds8KMG/kElo1fRU5YDJd2ag8YdhD1Uzpa35X2AxUfKW8wpqhCIV+L16j8Pe
	AttPnGiYv8TUxaaR/elYZ7zIjhEhF3S0jO5QP0liqV0Y1SNFU6KDEeUDAa4nn9gh
	0AVbHmWDu/V0OTk1iRt8tVMiePE68UQQebEdqk0xFtCoVzJN+ymNIoWcUOYsXtSC
	qcy/uAZkUpPBVKD+Cu2v+vHumLsPpMAche8Mm1mb2Yd3o7Mc6re94nW13wODu8+e
	A2Xwg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797917443; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:NNp2iokPJSA+O7viz2NaK54edV/0dMSACaezCTKzD7MRy/I
	uhNU9Wd3OwYx8KGGPgEUwZSFvNICOplrl/xjW1kayAXZaQI4ugqjrtigvy5qYjCK
	xOOtXPgZrXTItShjuyKAw1oz5RsXYrONMc7eYR98cY6vHuweq8HZ+GVGJcN/W97O
	Qel8jX2ylZAFAwGPHkE1x5xqJf8t8ODSW2bat2bgxREVOjHaAffTeStUUfA4jpAc
	CysrE4uCaVJh2kyoLhTb6bJaDho2fOpmQh8M0gwWxnCyCdZiG4fjF6rJCevQGIGr
	KFqf7WOvAZNHl1H1i1OxAliX+8pXFUPefx82F3A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:mO98Y35sMw2Ht9C0Zqk865Ra7CexTiw+lwsyC1A1q2c=:ANkstA5lYKTOgLdpX3zjs2D2gIDyAH3ceoRvnlM8StI=;
X-ME-Sender: <xms:Agsqa7-GzB3oVukqzti4NZmTqFXvyCwBfyuftnRNulMxnacvH_DJaQ>
    <xme:AgsqayHhqemH1Sx_btD4gWFP5qrYd3y2mKuXIdqmL3nvlfoBVsPuOsNTiC1B4d5pe
    KNS8OmP8_8A0q261BKi3oPU62A1TpnmR4_00Km6fUQIxqnDI_3gbvo2>
X-ME-Received: <xmr:Agsqa0kC3uHpF8BNCkbl64r-iZv8wrqgNs1UMU5lRYunVfL8BrRQlH_knYxUsHiTR9BGUEpQnlDS7opqzUcDVQaIb6d2tox1ZVCfMSPXmg>
X-ME-Proxy-Cause: dmFkZTEd6pAJDXwq+2rzR/auOvu5FL3o2HMjGiwNUXaWZ8QvQFCIp2UeBxSbuH6wR2/1QZ
    Wu5Vz99WPpoGPmdjPSzmySqxEm3HF2l5A67tCawzJBRWYP811deoZbYdTLT1eK+Y4rrUWw
    sAmGb16lwLIoxht2TPWOchT23wie4eQfZFJLdMYIwtuCKx3SbLLDWK+wbSbWEQBdxM5ssL
    eNe51SdFCdcKH/zJmFsuvHn2eIcCg3tZIpFbP1PZT9sIUI5JzivzyCfrmcITTYTKeIvWBH
    4sZK5JIRcfdliqJJD9Va6vxt0hvEPetvqQQBOG5Ycu32E6OqtoV4EqP7nVS+1yCfSFz2Mu
    tbnZCEtzk3/F8yLiu+PvBc7CkRDPKgz26Zzc1u9dWjtojRdXay/ns+nTIShE+OUBgtmByE
    KpaHVf1ybnvpsdedYZ5iehshA7QD2NxQrRMz56HzyjuO4ELFzh34eossjGI/ZBK0GIWy/K
    2WBlgSQMaaFg8AUaYPmbkJ+WQTGN06SE/dXU983QdH25SAOPqIFYwxYBjbmXUo67BIkfTs
    ACwIVd+VVDKyv76lfr/gT2Jv/ySca0g1u2EYOM2Zh4NubUGfoXVOqoMLlv2fSydA1vWMwJ
    /dkaPWHUpPtj0ShMVM8vUFbejIVqHIhk4EE0Zw+4vngMTL3BlMHEZf+8qJSA
X-ME-Proxy: <xmx:AgsqaxdKgFiyGJXx-ak9_Xxq6svS5763NIy5NMpEzb4PJtXWGnlBHw>
    <xmx:Agsqa6DHnP9FRswphVjNjNLlejJdISI4kGIPym2CKefKv0AMpJmtZA>
    <xmx:Agsqa4yLwkoog8Hem3T3giCIDpAz4PF-raPY0HP9iO3_dMgEeL195w>
    <xmx:Agsqa6jqLLV5g_ykDfEGvhjr73Q06SrvY56dVa3MaBqtvZUUZybZVA>
    <xmx:Awsqa5QN5kU1faHFa3yeXCythgLvGwG1R5_NjI6J08pOgOMHs9H7_iIf>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 00:30:35 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	p.zabel@pengutronix.de,
	ogabbay@kernel.org,
	zhangqing@rock-chips.com
Cc: ddrake@baylibre.com,
	royalnet026@gmail.com,
	sidong.yang@furiosa.ai,
	ulf.hansson@oss.qualcomm.com,
	abel.vesa@oss.qualcomm.com,
	sebastian.reichel@collabora.com,
	chaoyi.chen@rock-chips.com,
	shawn.lin@rock-chips.com,
	finley.xiao@rock-chips.com,
	diederik@cknow-tech.com,
	alchark@flipper.net,
	leonard@lausen.nl,
	vlwwwwww@gmail.com,
	jeff.hugo@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v19 2/7] dt-bindings: npu: rockchip: add rockchip,rk3576-rknn-core
Date: Tue, 22 Dec 2026 18:29:41 +1300
Message-ID: <7031c1b5dc20ae3b41cd1278887d6435950b42e7.1797916149.git.gahing@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797916149.git.gahing@gahingwoo.com>
References: <cover.1797916149.git.gahing@gahingwoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_213045_231689_0B4B8938 
X-CRM114-Status: UNSURE (   9.92  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RK3576 uses the same NPU block as the RK3588. Each of its two cores
has six clocks (aclk_cbuf and hclk_cbuf on top of the RK3588's four), one
reset and no sram-supply. Describe each SoC in allOf; the RK3588 still
requires sram-supply.

Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../npu/rockchip,rk3588-rknn-core.yaml        | 40 ++++++++++++++++++-
 1 file changed, 38 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a4903cd..2eb9337819e6 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3576-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -33,14 +34,18 @@ properties:
       - const: core # Main NPU core processing unit registers
 
   clocks:
-    maxItems: 4
+    minItems: 4
+    maxItems: 6
 
   clock-names:
+    minItems: 4
     items:
       - const: aclk
       - const: hclk
       - const: npu
       - const: pclk
+      - const: aclk_cbuf
+      - const: hclk_cbuf
 
   interrupts:
     maxItems: 1
@@ -54,9 +59,11 @@ properties:
     maxItems: 1
 
   resets:
+    minItems: 1
     maxItems: 2
 
   reset-names:
+    minItems: 1
     items:
       - const: srst_a
       - const: srst_h
@@ -75,7 +82,36 @@ required:
   - resets
   - reset-names
   - npu-supply
-  - sram-supply
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3588-rknn-core
+    then:
+      properties:
+        clocks:
+          maxItems: 4
+        clock-names:
+          maxItems: 4
+        resets:
+          minItems: 2
+        reset-names:
+          minItems: 2
+      required:
+        - sram-supply
+    else:
+      properties:
+        clocks:
+          minItems: 6
+        clock-names:
+          minItems: 6
+        resets:
+          maxItems: 1
+        reset-names:
+          maxItems: 1
+        sram-supply: false
 
 additionalProperties: false
 
-- 
2.43.0


