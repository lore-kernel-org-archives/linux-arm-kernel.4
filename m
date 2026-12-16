Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38B660A2604
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LdBBqZ0n;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mAYEdea7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f0Fj8me6Y2lFtFDyaz4dRK7oNTqyHehkCuIy5hKaZOg=; b=LdBBqZ0nbLoGaXRTBqqutRlmbQ
	ksN50RA7DTaekLzBnAWWziW20Ox/I/ss1jkAyB0QIGA21E0md4Kz2Gll62kgaWGKKzK+b/LZhYL2a
	EUYOiscyBMVe2sRfmWso/2UkOjqYR63y0Et052fUaL46oK6VYHJnzGgnLvrX4vJV2iNB57JbbE/QU
	PxbbmO67kI5UILAKHGH2e3kJ6wWUrPdd80c+lLYhD/8Gij0Tfz4xZRgKNElaYCehGRfXslBmccXtb
	FrKWGUgFauEC3vZVSsDlb/b267HwinjPNDzwfu08LeR3RLGl+/Nm+YPC3Q5j4c6Pxj13IX7KzO/gl
	o8MwJAeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfNc-0000000CBjI-0JgS;
	Wed, 16 Dec 2026 03:08:36 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfNX-0000000CBcn-34Vc;
	Wed, 16 Dec 2026 03:08:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D1C0B61289;
	Wed, 16 Dec 2026 03:08:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797390510;
	b=l2MzLZKVoJIGvcVgHPfvJCstWbJUwD5tFypa1QGAK7UMwFo7KTfh/sO11S5b0RkcI9Lu
	 iGRL/7dOzYhBq9Tq530I5aeC+OgbkRXGNtpEPQXmc9aIdlaaz8zWxGrdk0nZ2f+I/Flh/
	 5PWiGuJWa77tzpgJztD3QliXd0Nh0o9v+jAPGL5+8+i2mDyw7ohNFO4WMKWJNxMYZyXoR
	 6y5FwWI3AEhdvZFYYGyyURhIenp9KHIE2scmrjf+e1cFqyXkxmvRFMdfM3R8DCeHz5Y6P
	 zuzb/WbPEOeHat5ha1WPETn06jMEvVk24HJjz46NLPyBIWz7rDF1gkZmeWp/rm/96JA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797390510;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=f0Fj8me6Y2lFtFDyaz4dRK7oNTqyHehkCuIy5hKaZOg=;
	b=ywx4iKBGRr5DeO07Dy1DWCa7w/lbx5jLfgcAp2/f6tF14lovJWSEVJ7gycW70LI0INxr
	 MkCMA6R7nuL8TWA8qWZAfN/cl9Kg8+QvCVKcY9ywzngft0wT627r17eeVClQ7zTy3AgeB
	 r7I4dSrsUYh2xthVbGbq93abwxoYs1sniW5P7eB+Vxdm92P4pd7ofyROP0AiSBqxMhEWJ
	 M7yCobmcT/OB8dPz4Y8u/HiESEkGyp9BJFpO/qj9po9MBpcbjMkfP7DA6Z4tOH1csYayG
	 wNS0X2ZkKT641JrEj+EC4oGUywkRtZwVHoOe729l8qkA2FaFH5dC+cc4hWdndRCkCRA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 463A81F0156E;
	Wed, 16 Dec 2026 03:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797390510;
	bh=f0Fj8me6Y2lFtFDyaz4dRK7oNTqyHehkCuIy5hKaZOg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mAYEdea7Bl0UKF4TrViBZnpIXcZuz2YSc2QFUZ/XJ5LqgrChSdLeu78m3ex3iIvVF
	 nBIVgcz53+55FqhERpDHKsDN6XgpYjgq9vtupTKrcrq6eZdECX8BzaKsEYOziCCfxa
	 RFdO5gXqO9DqjJc9ZYR1+46FLrRawiSBfpoXtMaMOQLawgCyQrQSMpoA8zuDT3vTLG
	 9UlvDVcGvBmjcDKdryezwDw4I5bAIlcuQtenNXVQEaqfCzB5ZP+FW+K0gxmnuFueXc
	 lcLj9MRMcuZNHL7b9ZbWonilAIYuESLgttIMeIopFbcNUOlKhrXFTsmm/xkyyeCpCF
	 uhPfS3NNbRKlQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7230C54480;
	Wed, 16 Dec 2026 03:08:28 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Wed, 16 Dec 2026 03:07:25 +0000
Subject: [PATCH RESEND net v10 05/10] can: rockchip_canfd: cancel bus-off
 restart before closing the device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-rockchip-canfd-restart-close-v10-5-5343c16241a2@qq.com>
References: <20261216-rockchip-canfd-restart-close-v10-0-5343c16241a2@qq.com>
In-Reply-To: <20261216-rockchip-canfd-restart-close-v10-0-5343c16241a2@qq.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>, kernel@pengutronix.de, 
 Vincent Mailhol <mailhol@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: linux-can@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797390505; l=1589;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=BtiH+SpvjKvixfAAj78K/p0c/4nyK+OLusfbTHgtnRs=;
 b=juCflY/AULZWVjWiTrjim7mesCkRr14EtggFF3OCvsci+SZla8C//+v9jZj0uJpP3FD0xueCM
 /W3vekMbGMAB991nanCfx20kESoXX0AqopXvuem6rGgm0srfR5sB+SI
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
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
Reply-To: 1579567540@qq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Cunhao Lu <1579567540@qq.com>

The close path cancels restart_work in close_candev() only after freeing
the IRQ, disabling RX offload and stopping the controller. A concurrent
restart can re-enable the controller and interrupts after IRQ teardown,
or requeue timestamp work that accesses registers after runtime suspend
has disabled the controller clocks.

Call close_candev_cancel_restart_sync() at the start of ndo_stop(), while
the resources needed by a running restart are still available. Leave
echo cleanup in close_candev().

A bus-off IRQ can pass the scheduling check before close, then queue
restart work after the early cancellation. The final cancellation after
free_irq() drains that late work so it cannot survive close.

Fixes: ff60bfbaf67f ("can: rockchip_canfd: add driver for Rockchip CAN-FD controller")
Cc: stable@vger.kernel.org
Signed-off-by: Cunhao Lu <1579567540@qq.com>

---
Changes in v7:
- Keep close cancellation separate from restart and open error handling.
---
 drivers/net/can/rockchip/rockchip_canfd-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/can/rockchip/rockchip_canfd-core.c b/drivers/net/can/rockchip/rockchip_canfd-core.c
index 1cae86973da5..59a79fe057e6 100644
--- a/drivers/net/can/rockchip/rockchip_canfd-core.c
+++ b/drivers/net/can/rockchip/rockchip_canfd-core.c
@@ -758,6 +758,7 @@ static int rkcanfd_stop(struct net_device *ndev)
 {
 	struct rkcanfd_priv *priv = netdev_priv(ndev);
 
+	close_candev_cancel_restart_sync(ndev);
 	netif_stop_queue(ndev);
 
 	rkcanfd_chip_interrupts_disable(priv);

-- 
2.53.0



