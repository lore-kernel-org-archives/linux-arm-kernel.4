Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF0A606A6A8
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 17:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OpBYzfEt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajvHG6BH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WSYUNwnYoWiTD13nHZXfkuBsFvHlBDT/Y0w5aWbhGrU=; b=OpBYzfEtg1GI22JE5bNKO1d7oB
	uvf1CB3YPSlepG/X1ygsz763T7w+ffpbzeGLAVDCfT0rPRACr0+772jiNfYb1JeYy8phS9H0Y0KKH
	uBgKeGJ/dSBuQw72UwD2qu9wXoS0wPYp/2pw4L72sFZX+JTV3uT9x8mwq59jX1kIynCHZ1vvwIplq
	GdVdnd//Nxhim8uN7Ujh0e7kO5skC92BocBUIK0L4CmSj79zuLiMA3tOAhMXQyLA/kiHrMadtHDf6
	SOWZ+Yq5PKQQPP20dt9mnR0x8WT2dPI1rHBRXXgoIOW1c6O/87agsE6xRCpL8ZY2IRGcIitZQmF6b
	3cmhr3pg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnjw-00000005Tov-2g9w;
	Sun, 13 Dec 2026 17:52:04 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnjv-00000005ToF-16z2
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 17:52:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A544244446;
	Sun, 13 Dec 2026 17:52:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797184322;
	b=RGTKcAyH6vR/tzkVnHlF1MsXvLJaWwJcclMGk9dBj0G3NYv+POk/uoMh/KkU+qhCygnU
	 u4O0jY7YWzhByCdGmQoUUIp3Wqb/2u066n04OYLUetbHdoYgZD+JLAshhQBeyGNw9FVmd
	 WP+C634G2mwO6BGuK8YiSN9WolrfKkkGpeW4Om/ubvbkZd9VG3dN5eEvY4/ZXT6DYCPCg
	 RH0HcyijRJWdsSUm5Pz6Vo1y4DzcsjVqZjChJUQ8R7H96Zsxifw4GVNQU1pPhUGov3arN
	 WNs19hCU7W553IlF/1z+DCj3Y19p2DQWP/rm3s5W1NId069WBNjjPIVCiuGbr5tUVgw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797184322;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WSYUNwnYoWiTD13nHZXfkuBsFvHlBDT/Y0w5aWbhGrU=;
	b=waHErJFsG6hmeT7UI5JWW1ZKVk500bx38AdQEFbb0pZyYg/RBEZnNehA9EyveukKY2ax
	 kI1ad1lcU8bNi0d7PmizGYCFMZ0qwn+iXf+wijzj7EweMyvyA8uGFzmYr+z2+ozJq7xUp
	 luwHQ7iNXxIOCvlvZtzAxCJ3rHI3ARVKFNM/o10ECZ34opeQ0m+EdzfhWkimKSCdBRZ31
	 LrxRcoUYNeSOGiuAjBCjF0iBXm74i5Oy+/8dlFlXJp85xdTlMujYCiyqQ0wT/XcL3v9yV
	 UTPaXsQAH9kY2S81kSqG4IVZ8gcAQBWKASH2Dl8Dg4/fi+TbNQqLxaEVMnsI3yPjJMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 00DB31F0157D;
	Sun, 13 Dec 2026 17:52:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184322;
	bh=WSYUNwnYoWiTD13nHZXfkuBsFvHlBDT/Y0w5aWbhGrU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ajvHG6BH2IhPaiHuOrGF5CO3OCbp8IDowS+Q2cOrO0fb1fffH6p9o6JMUIYgNZN1G
	 tSu0hRHihuQ8YvStCpMkR2LP6uG5dJVZF/dR5nrvQDxR0fV2CJlwoKQxpB9t32dco3
	 uqCLcDtATXl/RKfhHkp8ahsqqrNqLUL/L2bKT430fSlX2Q+aZh5IhSsd2LipZKCzUI
	 cJQs8awK/tCyGHpX7AGRfnsMeopkiWaYNIwnghRU5lDpfu9HK/+YNSiPFz6zY0suSG
	 3hnYWU/SEinbjBysCAWYPI1YHT1Ot4FFN8a0IVEHNYXvFcPBGGE3bYseKuxbYZ+ItP
	 PM4YveiX00TlQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8337F5362F;
	Sun, 13 Dec 2026 17:52:01 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 20:52:02 +0300
Subject: [PATCH net-next v16 3/3] MAINTAINERS: Add CS7542 network engine
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-b4-cs7542-ethernet-v16-3-0cf059deb94b@gmail.com>
References: <20261213-b4-cs7542-ethernet-v16-0-0cf059deb94b@gmail.com>
In-Reply-To: <20261213-b4-cs7542-ethernet-v16-0-0cf059deb94b@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, 
 Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
 Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Willem de Bruijn <willemb@google.com>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797184319; l=843;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=e1YOeL+VQAXmn+uSSl/GQPBC8rKfNBKn34HuhD7KU2U=;
 b=vgIuqvb+LZIPkHBnel/EHi4SET845DxiNLhAXmuXohuAGCnYxHkWwvkbE/iA7kly6pkgkypkG
 ArFEYxcmhYZCdWORAuz4lcspmNzRUG8TLEmYp35IIy3ik7r2J+tbaU+
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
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
Reply-To: filipp.dunsky@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Cover the Ethernet binding and network engine datapath. The shared
global reset provider is maintained separately under global control.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 6daf09fa2f1e..8fc40589b117 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7216,6 +7216,13 @@ M:	Jaya Kumar <jayakumar.alsa@gmail.com>
 S:	Maintained
 F:	sound/pci/cs5535audio/
 
+CS7542 CORTINA NETWORK ENGINE
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
+F:	drivers/net/ethernet/cortina/cs752x_*
+
 CTU CAN FD DRIVER
 M:	Pavel Pisa <pisa@cmp.felk.cvut.cz>
 M:	Ondrej Ille <ondrej.ille@gmail.com>

-- 
2.53.0



