Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1690F606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 02:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kQUwKQFT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dK9uIQI1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HupR9Ck2Wd672xxEDHSIEpnyYgQj4Ct02M/ADAYwKQQ=; b=kQUwKQFTv7RljIqqsKk226lwcE
	PiazI3uoJNNKpq9ttdKjNWA/kRlaWiinSA9m0l7qSz6VeX3VSQrgyZkvSnmHtSdiBBhkY2Lb6fns2
	I/z1J69Ovb/eqvsQBQAkE4PYFBb3x/cWY1t/Gj+sOjDm5/gtyJEnuhI48KV/OxKxwgho5iDBnuDrb
	9kvnHgBdf46WEsVO1uzHlynIxfX1Pai3yit3nG6CE8mesTMVDT8vUPa9L6XWUwfCYzjBUutiihTjw
	yifh26OEAozQ1fola4ac0Q3e4v/sdFUOUOfQ47L38JKDszGGBi0ROrlEEuszqKeW8TYjpS2w+9lhe
	fqiM+/9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjoVy-000000023Vl-0XYv;
	Sat, 02 Jan 2027 02:06:38 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjoVw-000000023VB-257t
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 02:06:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8AD6860A54;
	Sat,  2 Jan 2027 02:06:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798855595;
	b=mDxXDzWWrVTDx4khFvmQaeoffEke89cmiFVlQ9oq1npkYQ02L9Loc4CK8A0qvYO7exPY
	 Ebu+Seiv86CqzOFbFZyy649pMc6yoUA2x6+/oyLsNSU72CH4wMWntvNiHNd1x9+QwzYnq
	 XBTJnzpjXPQPiPAAWFHXxA8HILzYOeF+BnQw/027pnATH0MLaKZ3mHAorAG0GLNOqKMZr
	 O2YS2zGuELGcQxauNiEWy81+HHr22cHwkvoNcbDEKq6M251eBX7GzK8ssghfG91Sk0LK7
	 gagY0RqXi/5nIZljOk3hEjhx9L0OR+6GqZ3M+TNNgyuSqTxph2h6wGC1R4OYduP4ojg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798855595;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HupR9Ck2Wd672xxEDHSIEpnyYgQj4Ct02M/ADAYwKQQ=;
	b=w7aoc8/yGX2irSJR8xU4friHP0ViRr+Vmz/UKlRRluzwUyTjD9bLaeUKbGDmGYxUNRtQ
	 3C8Nfp7vzmL4GY+/FRkZTQoWRDECy17AJUl3dNcIXDGu6ekKPetZdoLrlAgkGgMmq7csw
	 2Qczao+PR1yKAe1JLhVl60O62GO4QUIaMSgJxT1x7PdVD3CppOnK5o8lHQB/MIibyJn82
	 dTGZfeOG6QFnskSe8xn1eSgG3c/ygllkjdFcwlrWVjp1+qekGtixiZMCCrxFZmjE/w6Lb
	 EL7RlHW618WigWTuIqMKMqQVByVMfnreiHHM/5sl0XMKQTH4Pm4p6Yij86g7IObuX4A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CAC781F000CA;
	Sat,  2 Jan 2027 02:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798855595;
	bh=HupR9Ck2Wd672xxEDHSIEpnyYgQj4Ct02M/ADAYwKQQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dK9uIQI1Cacz1jdnkavXHPolnK+Kqgt3WFYZnTDTMRdN8QegpciYHrV0Rto53rOVF
	 NhewJmXfN8VqxJ71ZpYDSLEN/uU+Sed3XqrN/xhUp4wMu1UZ1fhSaJS+2TBdQ/FBe4
	 TH0jiatJ2IwGqjogr38QLNfKi1tZuMUG2SMU8o4gQVkB2DPSOw52QFXClpCxY+nGIR
	 u1KDYYyMYgCMUJisKhNlFGgDa8rFZrtrCvEAdqeXE/vSpnjINToLD2c6LjA/ywnGHD
	 32QiwgyNgpQcqWS2v4KmHtpqxKFeCxjFq8Xweh7LcxSdOtvDBgRR8CfqZTt60T63HS
	 Ab0a/BebG6RGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 57EC3593C5;
	Sat,  2 Jan 2027 02:06:34 +0000 (UTC)
From: Liu Yufei via B4 Relay <devnull+lyf98405.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 10:06:32 +0800
Subject: [PATCH 1/4] dt-bindings: arm: hisilicon: Document Hi3516CV610 SoC
 and DEMB board
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-b4-hi3516cv610-soc-v1-1-266fddf12163@gmail.com>
References: <20270102-b4-hi3516cv610-soc-v1-0-266fddf12163@gmail.com>
In-Reply-To: <20270102-b4-hi3516cv610-soc-v1-0-266fddf12163@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Wei Xu <xuwei5@hisilicon.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Liu Yufei <lyf98405@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798855591; l=921;
 i=lyf98405@gmail.com; s=20261028; h=from:subject:message-id;
 bh=idf5kZdoL3SalD9dCApReOQzZEnBCc+XykyyWPtLuAw=;
 b=jSNmTO7TmT0bZKktuCVWAqXv4C51/i0oziGzKYRgphY5ZTYqIRqI++ZWePeHSmJTCqE2gmnDY
 l9cf0Q3H/tmCVsVMBEIpgJ0fGXB36QGbC2GpHRJheQoVGILai1pSplV
X-Developer-Key: i=lyf98405@gmail.com; a=ed25519;
 pk=lc+pS6pGKgsSIrWd9Plh5gs4dnZRQT6qkyv+hvAy7hs=
X-Endpoint-Received: by B4 Relay for lyf98405@gmail.com/20261028 with
 auth_id=1873
X-Original-From: Liu Yufei <lyf98405@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: lyf98405@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Liu Yufei <lyf98405@gmail.com>

Document the HiSilicon Hi3516CV610 SoC and Hi3516CV610 DEMB evaluation
board compatibles.

Signed-off-by: Liu Yufei <lyf98405@gmail.com>
---
 Documentation/devicetree/bindings/arm/hisilicon/hisilicon.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/hisilicon/hisilicon.yaml b/Documentation/devicetree/bindings/arm/hisilicon/hisilicon.yaml
index 540876322..d1c7e236d 100644
--- a/Documentation/devicetree/bindings/arm/hisilicon/hisilicon.yaml
+++ b/Documentation/devicetree/bindings/arm/hisilicon/hisilicon.yaml
@@ -15,6 +15,11 @@ properties:
 
   compatible:
     oneOf:
+      - description: Hi3516CV610 based boards.
+        items:
+          - const: hisilicon,hi3516cv610-demb
+          - const: hisilicon,hi3516cv610
+
       - description: Hi3660 based boards.
         items:
           - const: hisilicon,hi3660-hikey960

-- 
2.53.0



