Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64937606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 20:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=caUnC2tD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/XVzPWL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+LzcSHphv+o08I3JUl6p2KSAC8ieDvht+tnY7JUaMo4=; b=caUnC2tDBV1rQs2sBLJCwPQzHi
	OfS39C8/UKkKVXjtzG5P7jR25/X8xXHhzTC/eZ79pkfxp+C1MM2B7kKhK50SOJ9qSy1O1Hd/TjbwE
	xkH6i2ZClQnR9yR2XNhgdta20mgTvEd8i41zNbME1YvJ3hwYVhuQAy09wn4bYg4fzqLaYaoL8Rmik
	2W3SmOSsEry82XwwsP/EO1Cg7hvzbM2GUOIPH4rqZ2qsfH4O3WhqjQUTUMQEwdX8nJSTwcBp0qt2x
	MH6DcZDICBK/qsDL8Y2F91+8MkdhMH+ySUO/BcCgcZGykCnLCUKM53i+xMeVnn2xb6zx044d9utP6
	dtXhgXDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYu6-0000000BXUo-0zZT;
	Tue, 15 Dec 2026 20:13:42 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYu3-0000000BXUa-2lng;
	Tue, 15 Dec 2026 20:13:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2474F410E8;
	Tue, 15 Dec 2026 20:13:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797365619;
	b=SSV+fvESIBK8AJmmMpZudhGuLzpG9YRwr1/bAkWYjHLVT4meqn5FvkBn7vji5RAcV8oP
	 ImnTeldgNFMM1PgShdJReWEwSgaLG9qbnIXdP/bSsueciV4Pu1vAFmcHPEOCfvUw9L59b
	 hL8YEA+4jbAYl5F9JldbbAelMMxgsYFDWVvqMrKu8L84mGwhPBWpbYJ+KFMdT8pdErhSr
	 t23EwSQ5zpVlhSRZ9UgV4YEKF3Tq0oixeGIvrS/+ZOdYbhoYr4W7RUADRx8uKgZUrOYcH
	 VUe7quby43B0IeQmUA9FFdp72lhGhQIYqxKb8dwF/nPS7wK9aAgbUNPNaNLRdTS4+XQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797365619;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+LzcSHphv+o08I3JUl6p2KSAC8ieDvht+tnY7JUaMo4=;
	b=joXxW9BkpGUbr+dqWMDbAYm0uJ85wpTckqEwQ7mzHj9dCJ77YxNjDK+7iPPVPclzbtg7
	 nkCLHJGXo5bDQ685xWQENOLgoZsbif47nsyyzxnym2g8fxk7gatT53a7ko8ZMRUDq78n2
	 Syic3lAlHcO8jrflPfF2JswGpKjIwFgLu04Wt4NHzd1gt3YU+SIldg5M9I6xrAKfO5ZP0
	 b4ouwlblnILoXwSurZoyfE7Oj0gmuCVl358ldf0i5uc6VafGSdk//QsPzYcTw15Kqz5Ni
	 TMBiKgvzkORCHPAtYBik2ZZMjpbYwTIlDkwFIHBgp6ww6S8jfYDr8xfURubEZjQTMAA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 73D361F00936;
	Tue, 15 Dec 2026 20:13:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797365619;
	bh=+LzcSHphv+o08I3JUl6p2KSAC8ieDvht+tnY7JUaMo4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=d/XVzPWLitemw8O918p0hpGCIMRZ/kzPN67l5Z1U/qi8aX+qScImcDT5JihGLn5pz
	 H8t2CyQt6TDzxg2TNxBJvaloAPM+TawPn5CtdfOywmqgNpwAUa40lasH0HIInU8/8A
	 GmrvRg2ig7QnxaGUUggtlK1lrfdCIUUkkJI4NVohVIHUQydMrUCrkIZbFL+IU0A8XV
	 +7fR2UGJi41YWNww50XyO9pJQJ5Ch3LW52w4wnkx1NPylQjgpg6cggrdW5pKfpux2M
	 Ri/v2hYsBdTTj9TYW4FiA9fcX7E2wvrH3gCelp9VGtfde8UaFlzxUy5ynA6EccrRmc
	 +VCWqhemAxMUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E0D3454339;
	Tue, 15 Dec 2026 20:13:37 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:13:38 -0600
Subject: [PATCH] platform/raspberrypi: vchiq: Return NULL from failed
 closed service lookup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-kbug-l2479-v1-1-6897a26ca653@gmail.com>
X-B4-Tracking: v=1; b=H4sIAHGfIWsC/yXMQQ5AMBBA0avIrDXRiVCuIhZtDQZBWkQi7q5Yv
 sX/F3hyTB7K6AJHB3te5gAZR2B7PXckuAkGTDCTKFMxmr0TE6Z5IXLbqNYo1FJZCMHqqOXzm1X
 1b7+bgez2HuC+HzJVM7FuAAAA
X-Change-ID: 20261214-kbug-l2479-7cd8fb82a18c
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Marcelo Diop-Gonzalez <marcgonzalez@google.com>, 
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797365617; l=1681;
 i=zzjas98@gmail.com; s=20261209; h=from:subject:message-id;
 bh=nL2H98MGmMm3maCcax+iajOtjgmqntaXJR3TsOMOTZM=;
 b=Db2o+2cGR9PSODffoJ/k6ENfuwsbrlr/h6JHJH5VEE+EIuhqGZzj/66nzzjjCbyaCVvo1zUb3
 Tpiri88Bt1gACSDlenkCiBYuCf6xf5Tidi7EQa5snloeXJW7tnYNYDK
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=HjBxYGLAafapgD/ZkFAPuZPQft4Em3KsG+24pbfhdm4=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261209 with
 auth_id=1816
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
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
Reply-To: zzjas98@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zijie Zhao <zzjas98@gmail.com>

find_closed_service_for_instance() returns the service without taking
a reference when the lookup fails. VCHIQ_IOC_CLOSE_DELIVERED then drops
a reference it never acquired, which can lead to a use-after-free.
Return NULL on failure.

Found by a static analysis tool.

Fixes: 3c27a36f2711 ("staging: vc04_services: use kref + RCU to reference count services")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/platform/raspberrypi/vchiq-interface/vchiq_core.o
  drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.o; no new
  warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/platform/raspberrypi/vchiq-interface/vchiq_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/raspberrypi/vchiq-interface/vchiq_core.c b/drivers/platform/raspberrypi/vchiq-interface/vchiq_core.c
index 48d6b1d74329..ae6372a26c8a 100644
--- a/drivers/platform/raspberrypi/vchiq-interface/vchiq_core.c
+++ b/drivers/platform/raspberrypi/vchiq-interface/vchiq_core.c
@@ -312,7 +312,7 @@ find_closed_service_for_instance(struct vchiq_instance *instance, unsigned int h
 	}
 	rcu_read_unlock();
 	dev_dbg(instance->state->dev, "core: Invalid service handle 0x%x\n", handle);
-	return service;
+	return NULL;
 }
 
 struct vchiq_service *

---
base-commit: 2074f453059e57b2dd8fab13757aaf71cebcd028
change-id: 20261214-kbug-l2479-7cd8fb82a18c

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>



