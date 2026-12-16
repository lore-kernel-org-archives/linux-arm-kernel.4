Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7C8606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eE6vxjZC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lq+dhXiA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2juQh2jQA+USY+yq4mggmenjNZJZEjFsdO1pkOM70sE=; b=eE6vxjZCzXMEIHUOFRCvJJhFa9
	9+NV2al5wRHT7B/9hJVgVyBzr9CdJG0sJCaAJraDN5bqaP1hKFOWtVaG3DY4K0PkzOQDQIaZp1cao
	N7EpmeB7nX1O0gBfVTm3bV+GD+Wu6kHEuvXv4etXAjBa63bCyPsCXwUhoGvvPMl0qw4DWfpmQ8Vvg
	SmAEV81DJXw/ZLI7BL4UBlHHXBy5OaDddBByee7E9xoa6YpH549QK86hkKl7OghPQCw9uEwT474Ks
	z4/0ucSig6sfD7u4eAcyZ3tx+n8RWMBlAx2Yj720RFcN180AZ5YH5HsinRfE3f1QvnP4aPov7K/o/
	5IWMPtmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfNc-0000000CBl0-2gWt;
	Wed, 16 Dec 2026 03:08:36 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfNX-0000000CBdF-3tK5;
	Wed, 16 Dec 2026 03:08:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 47C4E62223;
	Wed, 16 Dec 2026 03:08:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797390511;
	b=LmJhCH7I3+G0vjcVj3y8oKTei3Sj+pOy376CNeS2kQW9EcJRPRuoIGLPaD6xtFFxZIE5
	 UYDi6e7wsm8AiRHW0yXTpxIVYlXIAkxUSrryoSld5BAwqQGESQGh98QoJ031JFLTZHdaw
	 3ZgA+uj1TIpNw92vGOX0TI3xfmpmG3ltwEYZ/1kTjaKb+B6keFJTCZplXhXHTEpkVUNr4
	 0HtnloCzoyDIc0mnpwAHFTKzEb/D5+nVIPX5yX0MAvASJeiQkOuwU0f9zlcMnk0MolYtW
	 Oa20Bu3GRdQsMvlqeqvxjsTFLU4DHZyQ+zixqZHVzwfCqh0y/kfFJ71DLL/pD2Fn87A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797390511;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2juQh2jQA+USY+yq4mggmenjNZJZEjFsdO1pkOM70sE=;
	b=LcCYY+JIkOZiWvL/y0LEh2uj+3XKAFhrfT3ZWOAEsGVrvl4X5qeXswRq59bXIJ23YsxC
	 pgjnahR70UiYy+ZxsQDiA0CBm+t8k11uJ+RpvqMQi0AEvp2qYO/Fz9KWE3Lre4Oq4njPs
	 zWbAKdbc+xvCRPlqYAHdUJkKcnbPSU90nkQC4E+EzaAILU9d4DWfOoFteHOxx5uhXgn+0
	 YSzO2l6OepzU/7JpMiTpj5GLmGC201jP+XjYmmE30Sn3PPBXe3LdT/qZegS5OSkCzZueE
	 yNkxWCsDug1Paa9d4UbRjkc0vvgKVCMxmYuGAocPeA5PxHfhlgOqImrgIgvgmm9+w/w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4BB371F0156F;
	Wed, 16 Dec 2026 03:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797390511;
	bh=2juQh2jQA+USY+yq4mggmenjNZJZEjFsdO1pkOM70sE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lq+dhXiAp5bndnfMPLYfEk/mXZIVdhUEVm4nUoNxSLKWljiJTwsI0i6LgG59DS1Wi
	 oRPMvIRxDUPunn1eWE6q5Q4Pb8Ig7cZtSB+WvwXoj4xgObKeVDPpFDQNSFkUQ2fxWz
	 J6hoxPDEEBWGaTmLyxLt00hBOwV7KYCDVHmoESfY66976v3QkkJjgln4ZGbdFe1gEb
	 l9dcIYM1FQIu+Tx8YqkYYBUlzng7gCEYj0jYjgyCXaGHcCbZ2oiu0WNDp9xAB/7p0W
	 /twhMG0ZHwvYREjPTzdc6k/R5yEfr5OBwt9HndIgsuAzhFPVmhu4dnXnR2XkeBPkS5
	 r3dQmzgzDtswA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A546654484;
	Wed, 16 Dec 2026 03:08:28 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Wed, 16 Dec 2026 03:07:26 +0000
Subject: [PATCH RESEND net v10 06/10] can: rockchip_canfd: disable RX
 offload on open failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-rockchip-canfd-restart-close-v10-6-5343c16241a2@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797390505; l=1266;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=EvJP4wp8LEXjUpz2VtEFc2cnnBcD33flTJPNr1szA7w=;
 b=lOm2oIwhHho0uGynjzZOOkWqltq10citVh2jznmC16JIB0hq25e1Xip/4k910tdTrCT1Pmyw7
 pzg2GuCE2YbBQjwXepn+wyP/V7gQyzrEOZ5V4H+orh5TnkzFq1xWDmH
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

rkcanfd_open() enables RX offload before requesting the IRQ. If
request_irq() fails, the error path leaves the offload enabled. A later
open calls napi_enable() on an already enabled NAPI instance.

Disable RX offload on that error path before stopping the controller and
releasing the runtime PM reference.

Fixes: ff60bfbaf67f ("can: rockchip_canfd: add driver for Rockchip CAN-FD controller")
Cc: stable@vger.kernel.org
Signed-off-by: Cunhao Lu <1579567540@qq.com>

---
Changes in v7:
- Split the open error cleanup into a separate patch.

Changes in v3:
- Disable RX offload when request_irq() fails during open.
---
 drivers/net/can/rockchip/rockchip_canfd-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/can/rockchip/rockchip_canfd-core.c b/drivers/net/can/rockchip/rockchip_canfd-core.c
index 59a79fe057e6..d05264605efc 100644
--- a/drivers/net/can/rockchip/rockchip_canfd-core.c
+++ b/drivers/net/can/rockchip/rockchip_canfd-core.c
@@ -747,6 +747,7 @@ static int rkcanfd_open(struct net_device *ndev)
 	return 0;
 
 out_rkcanfd_chip_stop:
+	can_rx_offload_disable(&priv->offload);
 	rkcanfd_chip_stop_sync(priv, CAN_STATE_STOPPED);
 	pm_runtime_put(ndev->dev.parent);
 out_close_candev:

-- 
2.53.0



