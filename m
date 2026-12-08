Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B64B0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 20:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kPUiKaIL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8y7fxzV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wG5bvlwEkG6g9TYXFHc+UAhknXHq9bMx1otR3ymdUv4=; b=kPUiKaILxvcvLz
	SfAhK/0RQX3MfqZjK+Uvoagcy5h6VG4Ovk+n2WI0a2D6bOJIIsmmapTzqia9KWpbhZY2FM//1fukT
	FBlmyAlFk6f85rGFj6mApUwAAXT0SY/O4gzfepW8pA+i+lg9TKzFlsbbbWu30p0ToQmN+pghl3aBs
	9RhAImdyhsISklbPxn/U5e7De9ebcVoiVRGEjXs9SlBjTOG3bG2vcu99uFdjDpCMpR0vsx9lNNEUF
	JtggSimrR03Q/EzDpXDs4XkuGVEiuwlg6sdzdjAL5oQjsmVnn/4lnJLYZhGkz+x1753oWgsT3+QtX
	bzzEp2UL4hOo82uLZZVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1i5-0000000AFTK-1SSX;
	Tue, 08 Dec 2026 20:22:49 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1hz-0000000AFRc-433c
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 20:22:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1138F60D89;
	Tue,  8 Dec 2026 20:22:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761362;
	b=218GTFLTKWeUsI3fgnuO/0YJKdFsoeu/XNdQsUZBW2YkNzYlhnfn9j+ZLPa2SH7O+EE3
	 TNPOXa1DQEHJuhZHIz/ayIZW3ej5VFbNItXWkIDVteOzMxFhJ0bxybzFmVdPh9b9ER4DU
	 s/+CSjiV5gV9IsEOQkxIqVnFfDC6hUUwJGNF4j3O857XdoF+0jQfGQRQ8PEAaXPBLSiJB
	 RTmiFGxmpV7ARhg46IBTIFoLJlnjw7T6149qwrY20oXSQ4IJIKmg4T9JhBaOpycvx92A7
	 X9tmxw4eJc+tzyfTrq0aJyrfHzhRpS3naO4NwEDB/SY+6P1VIL3eLTRpBj4v7NogbAQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761362;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=wG5bvlwEkG6g9TYXFHc+UAhknXHq9bMx1otR3ymdUv4=;
	b=03XMegJRI9hIZNg1//lGAwxYX/ErIFjZj4Nuc9GTBJxz/uPXxVIjsq4IBz3u1BYuUTL8
	 vuGXXhsbhX5mUT/DhgU0fiAKaABBZ4UU26PPL4uD+nV2wiJ5h6sy3WbOTzQDi8N4ECi2d
	 n6TDjFKnzHpfFiB+2leHla/JnlemSsHdLJwO8hnyOhQCeNpiT1Lg4SmoBpeOj1avFRTBV
	 UiyLhKKE728SwayF1QG8/Zoo1m8KFXpARaHXDIVOsIykQwfohhZSI8E8WA8SItVOVKZSS
	 wS+Il8Eu6KiA0yTmPcNwhb6AFxOcipTdgkPiCxJo/szs9M1J1dKlvrs0vS/6di50C3A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F7701F00A04;
	Tue,  8 Dec 2026 20:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761362;
	bh=wG5bvlwEkG6g9TYXFHc+UAhknXHq9bMx1otR3ymdUv4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=K8y7fxzVHCcXu4kdbM6wKb6wqsvW2r5xn96pAyf1vS1UIfDmjfGoQPIMYAKxdYJXO
	 YtdRvh+IH1Kpq2rEuiEpteZvnrc4G2zdQ0xBqkui3Nv3aekdALKA9U8EJGBlB6Gnyv
	 juToL3Ds0tzuAHOS0S6O60xN3vrRQq83/KlVvHnIJSa9eTJXTNt/Fck9nN9PfJi1aO
	 aZ671mNoikAZ8qjuUZ7FiXWpj9WX6wi+lrACRZ19bShf3AGbHOEJH6bIrlBPR6TW/8
	 TX2pt+PQUnQZNlT23H5Iq4TcxQMEE27+DyPpPEPi4CL10r3MVgJMwr7kt9gPYQ6MfV
	 j3op4y6dDMNdg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C668051543;
	Tue,  8 Dec 2026 20:22:41 +0000 (UTC)
From: James Buck via B4 Relay <devnull+jbuck2005.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 15:22:41 -0500
Subject: [PATCH 2/2] hwmon: (scmi) Keep sensors the platform cannot
 configure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-scmi-cfg-v1-2-05705bc92b5b@gmail.com>
References: <20261208-scmi-cfg-v1-0-05705bc92b5b@gmail.com>
In-Reply-To: <20261208-scmi-cfg-v1-0-05705bc92b5b@gmail.com>
To: Sudeep Holla <sudeep.holla@kernel.org>, 
 Cristian Marussi <cristian.marussi@arm.com>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-hwmon@vger.kernel.or, linux-kernel@vger.kernel.orgg, 
 James Buck <jbuck2005+linux@gmail.com>, 
 Marek Vasut <marek.vasut@mailbox.org>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761360; l=1954;
 i=jbuck2005@gmail.com; s=20261208; h=from:subject:message-id;
 bh=aZcFKkElt+sFzbigFyTRwo3ZkiF+i0FWE1U0hppUZRY=;
 b=f3/GrvdN/XIvxa+qM3tfpUvdofyGafLLLXS5SCCmRLkcFHLZI4Avt/Y8UMsUF8ZZi79/rhHlx
 XPRChyZdzvvBddqc5xwGCu3hZxShzfXeItiRn9EzbBnYZqPwhKVg8Ag
X-Developer-Key: i=jbuck2005@gmail.com; a=ed25519;
 pk=LmNzr/W1tT/QVymgnQF1QVNS3MKhPSgg38UOQ0gYYGw=
X-Endpoint-Received: by B4 Relay for jbuck2005@gmail.com/20261208 with
 auth_id=1805
X-Original-From: James Buck <jbuck2005@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: jbuck2005@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: James Buck <jbuck2005+linux@gmail.com>

Since commit 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they
can be read") the driver enables every sensor with SENSOR_CONFIG_SET
and leaves out the ones where that fails. Since commit 68af85b730f9
("hwmon: (scmi) Configure sensors before exposing channels") that
covers the hwmon channels too, not only the thermal zones.

Platforms that do not implement SENSOR_CONFIG_SET fail the request for
every sensor, so they lose all of their hwmon channels and thermal
zones, although the sensors read fine. The CIX Sky1 firmware on my
Orange Pi 6 is one of them: every sensor logs "Error enabling sensor
... err=-2" and no scmi_sensors channel or thermal zone is left.

The SCMI sensor protocol now reports a missing SENSOR_CONFIG_SET as
-EOPNOTSUPP. Keep the sensor in that case: the agent cannot change its
state, so it stays as the platform set it up, as it did before the
driver started to enable sensors.

Fixes: 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they can be read")
Cc: Marek Vasut <marek.vasut@mailbox.org>
Cc: stable@vger.kernel.org
Signed-off-by: James Buck <jbuck2005+linux@gmail.com>
---
 drivers/hwmon/scmi-hwmon.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/scmi-hwmon.c b/drivers/hwmon/scmi-hwmon.c
index 91a63e92c..9762b296e 100644
--- a/drivers/hwmon/scmi-hwmon.c
+++ b/drivers/hwmon/scmi-hwmon.c
@@ -325,8 +325,13 @@ static int scmi_hwmon_probe(struct scmi_device *sdev)
 		case ENERGY:
 			type = scmi_types[sensor->type];
 			idx = --nr_count[type];
+			/*
+			 * Without SENSOR_CONFIG_SET the agent cannot change
+			 * the state of a sensor: keep it as the platform set
+			 * it up.
+			 */
 			ret = sensor_ops->config_set(ph, sensor->id, sensor_config);
-			if (ret) {
+			if (ret && ret != -EOPNOTSUPP) {
 				dev_err(dev, "Error enabling sensor %s. err=%d\n",
 					sensor->name, ret);
 				continue;

-- 
2.53.0



