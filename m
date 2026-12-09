Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09BD2606A691
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 10:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YB9xqHV4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPLm5mGD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AxTOpWtlyG/1fT4QlQ5F09sOiDchEQp/4xfquKQeeD4=; b=YB9xqHV4Q9wDQwlBBMnDAmeNjG
	azj62jZ9ke74iX2SKPHvXOi2Hb7IiPKe/SbvgpHU1SXxWVssUPtcVHNSJ08SC4y1UrxFQ0k7fgG3r
	aIEzVFMPiiGRMeVdXygdEw0BulQ7mehz2rB/XlsKu5H34hZWpXfP61DAHR5vEZXmAYAIPUtmJJiwc
	DJSI6DJGChdUmU1LQqGiEi6Ah2bkAaY80qD5qQ4OWDsdRiZaqfKsQOs9mCLY4FaTeOf91ReJQTY2y
	kZwP3HIejUGyUI0oo6OE7cZDfa9zz3wRIfBUz7GgrR5pJmbfkF0GIdENvXCLgedsFUdUrJ+cOKniH
	TeuFIEsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF5s-0000000BbWt-1oqo;
	Wed, 09 Dec 2026 10:40:16 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF5r-0000000BbWF-0gWV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 10:40:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9A79A62243;
	Wed,  9 Dec 2026 10:40:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796812814;
	b=lde59Q8e9zEbwg7LYyZrpu+boD+u0BzWO0bg26/gPgYLzdV3mQD+EOvWs1F/iQKX3GwH
	 +KmAeLap5JxZMLuBOwvM77plj7T0VurJFcYB0EAMPhKhiIydoJJyoUJcjL9MJkRlILHNI
	 xsHAX1dL6HUee8xjM2e4Y8avlgpxpTmUnDFYd11jXCtTwnLHYjPz19f+4hUSDv9kswoP9
	 tFP2QLEQwGl2w2vZFFELDikmp2rXhfDHrFx4Agrxqw9Ff2bO+IkmoQgVLhGsJgUibMUQd
	 U8t8f5q3wj8zibfoJ0Pk9mp+1faiqKfoEZ1lJiP65peSYV9tCp8oFxQrYsjhKaCp7NQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796812814;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AxTOpWtlyG/1fT4QlQ5F09sOiDchEQp/4xfquKQeeD4=;
	b=qeS/VyfeVw6BiJdCwjn46WgDfviQh9aWOhreP4iQh9CWdkbfM/Y/yXHduP4KWs5lqR4W
	 AXqcD6oVfdlIORkoefENc7Njs01jULF5a1zPIkbtK6gfaCCDLao4pxmTza4PqAvf7MP/S
	 7gFp3vC2CMeUFk1HvBqthtu/1uE3a0aFODZ/5FPz/zNGiFc1VW6HXA/oSpa1QXxFEGFxl
	 TwvC6gBlq4Yul3MniPCmVxICpo66GoygWp6tgm90M1oOp0PegIJLyrW0XQ7DDCTNrtvnS
	 0TT1x+KE6oWK5wG3jn2z7GxcBUm2JU93KT1I6iWEQDO3icncCagAkIXpGUwE6zuTsjw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8793E1F00A07;
	Wed,  9 Dec 2026 10:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812814;
	bh=AxTOpWtlyG/1fT4QlQ5F09sOiDchEQp/4xfquKQeeD4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SPLm5mGDna4I5h08722zCGI7dsU/+P5YZEEjFNX2jrhYTjNnjFNWiJPCeASoFQ8BM
	 LuQ3RiZvIbNYnU+u2ShZD4DCRhRGMzUtinTRPyd7YkMOkhI1yQ0MfRakOEgUO6V6Cx
	 kM6HYbeEH+tJmg4F9mZDw1piDzODGOKcuLWtlmlDt26VmI+4PM2Y5sscuFlBlz1V/f
	 ss9uMokHWTsVRUneAGlRa5NQVaCmNNoQwVEuHWfzp5yY0dKt2OjEkgIl+6JBqxa23U
	 YUIDywTN/M/suCw8Gpj683Hx+KDlRKAgJ0ah/qimOuGQPAGnoS2jbh4HH87uUB6beV
	 AhT30PLwBwh+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 15F8351876;
	Wed,  9 Dec 2026 10:40:13 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 13:40:13 +0300
Subject: [PATCH net-next v12 3/3] MAINTAINERS: Add CS7542 network engine
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-b4-cs7542-ethernet-v12-3-388c22942101@gmail.com>
References: <20261209-b4-cs7542-ethernet-v12-0-388c22942101@gmail.com>
In-Reply-To: <20261209-b4-cs7542-ethernet-v12-0-388c22942101@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796812811; l=843;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=tAsX2NXLrsoAXUDfKsWxroVnEjUGShzFEi6DA6O7KPE=;
 b=ace90kmyLOytjByt2o+SVAWsy3pGHsShxLN/4HWKV2Tv41kWnTODnXhcf/v2IrynYO8eUfCqJ
 U/TqPtT3K8XDfYlBPHGlGbXxcQBshzObuSVWfPljvqdf8gon88RNept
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



