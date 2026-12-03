Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 339FB606A333
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 20:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QQDSwy5O;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M21OKMwh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kc/nCNEIJGVftZDzXH20JUbuA92lvoZB3uBc3vh26zw=; b=QQDSwy5OPVTcD8rP7+Q4gYCHJ8
	Ui2Bc/ea5Nqn3J49+dOcBLNrm5UfgZK/YELojXr3ABeqJGRVHLiwjPWDnwfR8RQdkZYHH7zr+FWAH
	710LnA3jg+fAgVyJCapKIFPZ8GdYgQZcWugzxUgu7LRkufqvd/p1tD3Xbg3GyZ2pNlyya3aDuvMK1
	zr/oeIItaqACiY+znWTzMA0ujlJtkqFMU/bj6kxtO4qlQl0tnzhB7Sk61BenDVD+ioQ2MOgX348Gt
	H00LnWZoy54V9uJTrYAFkkN8/hmcLAGXkYeD3TJ9HRrwBX8kcd89CRR5bx8p4s5ddUl/m+h2vxLKf
	aI+aj/EQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZDlk-0000000FxM4-0Rom;
	Thu, 03 Dec 2026 20:51:08 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZDlg-0000000FxL5-1PlI;
	Thu, 03 Dec 2026 20:51:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0C98340278;
	Thu,  3 Dec 2026 20:51:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796331063;
	b=XcjAtdQ4821w+398jQ/VFDI8Ee86SVeqRWCflmWjq+5lAWxI3XrA5LYobHQ2V3sbnhkc
	 sjTku1gQtAraBtT/Mt3SU1T7p63SrHNOP8MlaN3NMyWxdcn+fIgvWR05Q7EASfbRMQ6Z4
	 b2GW+CRkFtD8Z7OwymMsU3JOOhxOjaXaZOD9VZGNej3Qax7NVZbQGsZfqLEeIKUDWtTYj
	 SmJo668kt+sFOmcyP+zWwQVGVS1VHO6DYjuQZMNlKKoSIkRg+t8d7XTJn4xf21Z5cb6nU
	 jHx6K7mYC8IS0Milt4wGUUhkV90qmE13SbKe3Z+A4ibJda3WY/rKqJyUNieIf3NZMSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796331063;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kc/nCNEIJGVftZDzXH20JUbuA92lvoZB3uBc3vh26zw=;
	b=KydWKYSBUo4xND1xAPxjY46rwZ4Nm6uPeQPIDEviLDe2UXHK+HtDzFfXvyi8i59hfHC8
	 gumE+XScEJEUJvs8xu+GWlREaxwTw82n/5pxSXoaXtoIJy3Cs8GQ6jzgogl2FHgXgOowN
	 hgh8JhsvZpcBj89VEKtahUspXVYqYW2RxDO3nqHHjJNMK+hfOJYsryzMw9Gd8puVNhdPW
	 j1GvK7t+SQYvabPsMOcIow6VXK0XbqdluGH4dXCxviJxMd1Sr2U6T/L+DYwMVD60EYiwy
	 AX/z8J5zDjFSsT9vDsRSgFlJxRV/0BoZIqwppLcxpH0RaRI+HnN9GYKbp9zAoEeldzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5EEAD1F000C2;
	Thu,  3 Dec 2026 20:51:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796331063;
	bh=kc/nCNEIJGVftZDzXH20JUbuA92lvoZB3uBc3vh26zw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=M21OKMwhanp19XZwByuQBHyQIGAQYzcecpY/PQ68tBEd89jBcgE1b7LNW/LKktoE9
	 7aC4Sq32Yrxl80r0/R970hW9P2G81PftpPkhXx3h+ZRqcGp01sFJL7XUdjoIDz/1YR
	 A8EQRf9I0YALlgEuLKWII7sN1j2Yl0jB6ijKXzRM2kV/3pAKaIfoHXWKDGr3rtvqzr
	 V8ySL84tPnacxo3GelP4K1V1xPU9smCGY4wh/+SQGkGmxDwqBoTnp1rxcTyO6cSeaS
	 ZcoTxNXU6SFlBuL6kTwZbaObcN1eHTX8VFW8RKCB+3AvP0MDrP0nSl0Pndw8LFQYvd
	 fDGH4/RNpLrbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E36DE4FAFE;
	Thu,  3 Dec 2026 20:51:02 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Thu, 03 Dec 2026 20:51:00 +0000
Subject: [PATCH 2/4] dt-bindings: usb: vialab,vl817: Add VL815
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-h64-usb-fault-leds-v1-2-8d2ff6b6c742@iav.lv>
References: <20261203-h64-usb-fault-leds-v1-0-8d2ff6b6c742@iav.lv>
In-Reply-To: <20261203-h64-usb-fault-leds-v1-0-8d2ff6b6c742@iav.lv>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Anand Moon <linux.amoon@gmail.com>
Cc: Dennis Gilmore <dgilmore@redhat.com>, devicetree@vger.kernel.org, 
 linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1124; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=HfwoPN4GPvpUIecZgmIIUL/khvOwK4mavg6exRvEwFM=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNmC10y2ssxYdGqP5u1i7QKb7Pl2bq/3aoT15O2a/M/Va
 XnoG6mNHaUsDGJcDLJiiiwTDmncylhy9a+/h/kDmDmsTCBDGLg4BWAi6zkY/vsynbBW/rDmUvS8
 2cw79j43Dz3+es+HjMhOr2tbsu68irNnZHgu5fj9TNaG+izODdP9be0LmRbrzKlftrD8U0nXdfE
 96zkA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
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
Reply-To: iav@iav.lv
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

VL815 is a 4-port 5 Gbit/s USB hub, used on the Kobol Helios64. Like
VL817, it shows up as two hubs: a USB 2.0 hub with ID 2109:2815 and a
SuperSpeed hub with ID 2109:0815.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 Documentation/devicetree/bindings/usb/vialab,vl817.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/usb/vialab,vl817.yaml b/Documentation/devicetree/bindings/usb/vialab,vl817.yaml
index 01c4acb810ab..cd48ba03edb0 100644
--- a/Documentation/devicetree/bindings/usb/vialab,vl817.yaml
+++ b/Documentation/devicetree/bindings/usb/vialab,vl817.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/usb/vialab,vl817.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Via labs VL817 USB 3.1 hub controller
+title: Via labs VL815 and VL817 USB hub controllers
 
 maintainers:
   - Anand Moon <linux.amoon@gmail.com>
@@ -15,7 +15,9 @@ allOf:
 properties:
   compatible:
     enum:
+      - usb2109,2815
       - usb2109,2817
+      - usb2109,815
       - usb2109,817
 
   reg: true

-- 
2.43.0



