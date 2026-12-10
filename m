Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9B1606A331
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b2vxMRvF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVC4ikxQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AxTOpWtlyG/1fT4QlQ5F09sOiDchEQp/4xfquKQeeD4=; b=b2vxMRvF/350fc/5kB3am9XrTB
	m7Hb10lUiv46CryFeE1I8cf0WisEIfkk958TMFZHJi4zMUKrG+Gn0XH/k7MO2HfAQZoTaVzyqXukb
	nizp3v8xdPSStBPTZ4QMoBvYqmykEkvj5POckz1+TkkC82HSyv0Q2n6p/PL45f8AY+LrnrIaTvWmf
	nViyGHEA6cx6/QN9q2XyiLTLiEpim4nM3rnceHXmU1CdMBj1NeqZkq5u+MXHE3PTJ/dzy1VsRtvLl
	D0UcsIzQZcBF+TdMYxMt+AcxNN2EnhVNyFcZirow6+ReYjIODdg3ReLE//M32513U09ZSLk1xH1Aw
	4p2Mo6mA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbby5-0000000Ee7y-0MID;
	Thu, 10 Dec 2026 11:05:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbby3-0000000Ee72-3KVw
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:05:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6248244285;
	Thu, 10 Dec 2026 11:05:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796900742;
	b=oTfdiSl7a5N0e8xfkZgZ0Q/Y30z1fWlBq6pkLW7RSXOsK0iZnVxQURVMQPUdEWH0wsuk
	 GnjHtZOPLQqlUqwmY1MEyc0eEgFt6zaJQLXhn+3VA4XmOBhCv1rsCWCD31smMGGyRp2o3
	 bIN35efHt8slcers9ZkKq1eK3uju55C13VZwR8QTM84cufk9M9tBDWiGsCth9NcdDeu7j
	 rZoN9niHqdJJa6WvJx0fvSMSC+o8IQoBBLONQ+TIj+FfVhNlHXn13flBGLH1iSH9Ettd3
	 V5EeYXpDcD0O6wbR3iOg4kmU5CrxyvKFObDvAP7driq+cw2GcMpZtQ6kKokHre++mqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796900742;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AxTOpWtlyG/1fT4QlQ5F09sOiDchEQp/4xfquKQeeD4=;
	b=k4WJuA7mLx8FdN9ma89OK8LcmTlMypUcRFdgOLtAyocCZHUZ1eGK6SKHXybJQ2LZYE88
	 UcHYWimIJ02cOSaYGV5HyfK8gvj0ZJHzmnpfR33jL5FwnoGEG4AN+BqOPERH8TYnhZPov
	 lIu7sVOb+wXqts6vCSIFOAc6cA9ipvUNgw/x/PNdFMhU6lYKgBykrFYgqPy9HVRtygGer
	 kGGIquvManAPO+EQIoEJXwjxrIR4XJ2YcM3adiG/Gg1AGmqB1EaPse70UFDD/Qj6uKlwq
	 o3jnhyKmfPpkIw7w5ve7ew3StpjoZ+v6LYy2EhR7muNeNk+Ru7eySGmHKFgGWQ1RvnQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 571471F00A11;
	Thu, 10 Dec 2026 11:05:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796900742;
	bh=AxTOpWtlyG/1fT4QlQ5F09sOiDchEQp/4xfquKQeeD4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jVC4ikxQV3i21H60kP1fB83t0CbmIRKjuClaybFGPe39OksVGtS3VD39tLkrQ9zXa
	 ja1G/9pOFaz7QRMT4P5XxITSCZtf06XIMqpOLDFlUEngSquAAc9u2jYT5+57jnrIWk
	 IkRQx7oRPVp7Jk8PKIlhnhYPcKixRHd2W9Pw6dZs0ghzRFeoz8+AitxHHbERp2dLdM
	 zg/qzGNo51aqpC6E5xetV9hhRj2D604G1nU81XpprDqgJCYMJdkoGlgc5HDxQIBBsD
	 NkEirAhXV+X829Ymop3suh323IGeJouaA1T0pYCP/kxvQySUX7uP6rVzMTh4bSWdhM
	 vW9T/LBnEMcYg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D673751F48;
	Thu, 10 Dec 2026 11:05:40 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 14:05:41 +0300
Subject: [PATCH net-next v13 3/3] MAINTAINERS: Add CS7542 network engine
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-b4-cs7542-ethernet-v13-3-025bff965171@gmail.com>
References: <20261210-b4-cs7542-ethernet-v13-0-025bff965171@gmail.com>
In-Reply-To: <20261210-b4-cs7542-ethernet-v13-0-025bff965171@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796900738; l=843;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=tAsX2NXLrsoAXUDfKsWxroVnEjUGShzFEi6DA6O7KPE=;
 b=vPpBo2E9uM97ah/+5yggLn9cZdYDoEkmmqeuQ2u9+fnNtX7hJGQbGfedTCJdiSngDzAsx6cRK
 DVd/5gkyxFWBo0ugD/upVfnWy1AS9hMEH9czMGQ+1X+VROlIPfL0Nqk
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
index 528cd2932098..2f0e4d9b6dd7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7200,6 +7200,13 @@ M:	Jaya Kumar <jayakumar.alsa@gmail.com>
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



