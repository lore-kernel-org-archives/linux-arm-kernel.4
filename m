Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8310860716C5
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 08:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wO1F+Ni0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hEfZVz7Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rv2fpAIBTgYoDwh1t+MoulXYU70WDIDTuOk773p0xrI=; b=wO1F+Ni0ogLsc6Yc5dy1DVEZbf
	EoTD6MnjviNZmbk59wpFlO238YLBvkQce9bSAJj8DFX1CPbWvadFnpyq8XaK2UbJUHs8mrmTM+kyg
	a35z7MFV0d3qIXHHPxSo+2/dPVbkAnaPTCsV+TeyaT4k64NzTEyrJdV/9xiAWdGW8jXcTodG228io
	XFpm50aI/YYa44fEwXV1Ls21s5U23sqr3RDkmJYzstvzeY/cuFuPhYFnO9FdBIb/JS1yK5T1Ffrf5
	nDTMpeffc8kUSz/Vx1xsjj5XhxdpufuPRjP0VwYbSlywOuAxil4aUu5PDAN9Cw//rIEjmRmmrwg0H
	G0Jaw0vQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf3V-00000004DCq-1OaT;
	Sun, 13 Dec 2026 08:35:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1n-00000004Ahk-3NN3;
	Sun, 13 Dec 2026 08:33:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8B0D540C35;
	Sun, 13 Dec 2026 08:33:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150835;
	b=Fffrb6AIpM6Ujwu8HpMPNoFKs92kqhv7zRzRmSjT3VbS6I2uN8yq3uJUfO+j6ov2FApw
	 gQBuxCfLaB+frUE3Uu0Zfv+eBwvjAtwrgX0rwNBKryWJ3ign0893ckh9HeAjV+mqu3J55
	 kHyFNfsSiDWp9vUwmUjqfrgwY+YsEEXIZK2Uwx7VhIegw9TyxXKWSFyLDlf6prq0O+UKt
	 SKKoqYn7s0n2jDa0QuS1kZynwUuf3iG+OnPsMx4CEGFIXqqxXz3rWSmYj8efIB4eCMew8
	 2C019cs5bNYrse9sImd1nN7wCCfbuAf5s52sQtkwz/1aQTF/R2jQy610xR+ZWb05zTA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150835;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=rv2fpAIBTgYoDwh1t+MoulXYU70WDIDTuOk773p0xrI=;
	b=XnbSgLyT/UJWMd90n+yIL+k4QX8ZkkML1NDBHkibQPeOBclAGVQUorsmetxoKRvGv+k2
	 N2MbEBDGuue0wq+oPfRE4IfNIARKUAr/pVrBr5+iNamnfuAXy+j8kprY3FdC/q2cJC9JD
	 4vUVIC+CykTh1SgTaA5zBrvmSO6cV02Hqlmk/aHuFjk0GxX2ssr97ZonZjMzXcmgR7dgk
	 QD+zZ5v52uCOMWAI8+8Q8z5uZ3vbQF4vNFZROAI7sAc1+7WY2xdAAbWQrgDOmMQnPNuIx
	 PnqxRLGvnru2z9rZHiAmwRMz+sGlcA78DpSzw3eL8nVzwESA47egGdqLjbhItPvYxzA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EE1851F00936;
	Sun, 13 Dec 2026 08:33:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150835;
	bh=rv2fpAIBTgYoDwh1t+MoulXYU70WDIDTuOk773p0xrI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=hEfZVz7Y8fRDp90wCNOezCDEI22fefsyrBz36z6RNQ7pQ2fo/N0D6vrbiLQ7Qy1FD
	 0ei3M+SE9m7QR4wEmSW0K1Mlt4dil6Ej4HQd0GijQexO3pCBp6EQXqvCXydh1IRZwl
	 Jdclapr1g8E0+dRn/Vi2qoeafVXHZxFlXmiDdgbFQddBlVgZWF9sNYeF+GwSk8KlAT
	 ezDbNgy71lFemMR6SkBTG7T/klGtp5E9+F/UBoT/cG0/e5i7HDxptz2F0Lsr9UKJeN
	 HNucwJauv8o6SZ8GjnqiOyVelgEqS6naFs83Ze74R96ceI4d5otqolfNaqadq/3vqb
	 UFnG0mq8FoCEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7C280532DA;
	Sun, 13 Dec 2026 08:33:54 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/2] i2c: mt65xx: Add MT6983
Date: Sun, 13 Dec 2026 14:03:53 +0530
Message-Id: <20261213-aries-i2c-v1-0-2fb1592c46cc@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqAIBBA0avErBN0JImuEi3MxpoWFloRRHfPa
 vng8y9IFJkSNMUFkQ5OvIQMVRbgJhtGEjxkA0o0CpUW9s0FoxMetTVVLaXXPeR+jeT5/F5t9zv
 t/Uxuewdw3w/FyY4fbQAAAA==
X-Change-ID: 20261213-aries-i2c-f23a65800f3b
To: Qii Wang <qii.wang@mediatek.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-i2c@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150833; l=1048;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=CZKnuEwHPOnuATKh8T26LJFFkeyu3HeNrxH1IF6o0rs=;
 b=qoxOqb/xbh/JlrKBA1YeWms/w0ox6bngzwQKTP6cp+sveCIsk59LGHms03iCVhkE3IDiQuQSx
 3XxmRA/tHuFAgkXoItbJUKgMPMFlHHsjliE7lyNrCJ1IAhpR1Az9il0
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: venkat.yadlapati@yahoo.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the I2C controllers of the MediaTek MT6983 (Dimensity 9000), and the
controllers of its SCP subsystem, which the AP shares with the SCP: they
have no DMA engine, and the AP has to route their interrupt to itself
and resume the arbitration with the SCP after errors. The MT6338 audio
codec of the OnePlus Pad is on one of them.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (2):
      dt-bindings: i2c: i2c-mt65xx: Add MT6983
      i2c: mt65xx: Add MT6983 SCP I2C controller support

 .../devicetree/bindings/i2c/i2c-mt65xx.yaml        |  15 +++
 drivers/i2c/busses/i2c-mt65xx.c                    | 142 +++++++++++++++++++--
 2 files changed, 145 insertions(+), 12 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-i2c-f23a65800f3b

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>



