Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03AA606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 20:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FDWkOUPK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOI9LKg/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wG5bvlwEkG6g9TYXFHc+UAhknXHq9bMx1otR3ymdUv4=; b=FDWkOUPKgUniay
	3oum2cHRXRSX7PNg1Dt1wSpVqBvTerhAkE0EfYANzyZ1hD3wusxomyoypyt8xiw1yDKpuCYT8dz+M
	ojvEXJ2cmz4/a9jZG3DNc3h90X5McfDmarKMXlzj+teGIOvIFp+Km3pF5ARn4Do5wxi+7fQJjTN1a
	WEKi7/3sh4QOzud7kBEsaXtT7NKXEXh2x6RIDlDTl2YDRVrIYSzzdh03NjI/k0XZ6f+y0+2wHJGyD
	VD/CUPeOc3+xcdUc+QdRX2Z2LhWdzTxLVcDWqdtHxVLYlV5xUO3G1713+E+zEoP7EV35bX7U1UKnN
	aiCP7zFtC1J3yqvKxZ1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1mc-0000000AGIO-0u8y;
	Tue, 08 Dec 2026 20:27:30 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1m2-0000000AGDe-1XMP
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 20:26:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CCCAC62016;
	Tue,  8 Dec 2026 20:26:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761613;
	b=HsMV9pFwzxaX16w5U5vDsN19nipgOlDvuxDFbTgn5GdtXeKlIMNGkZZ8obnuKEIovx2w
	 A2uDBk7+QOVWcS0pMbhT1rneEI+wnGxUmE560Gxf+79K6xWe0loKPRhtNYzidNs4P6h5E
	 UzC9BeVf/rfXp0utNFYTXi9rwXsmnMPGoS0qSBGtGCAU3SD+8tMUZ680Hwpia4mxowBcZ
	 ys7Ynoz7bzBbA/t6xNehCyW1NXXainWQJLJOBi/u5eOZdjuTVI5+KmepVGkodJltQQfHL
	 R8HnCrv/kM3LwJKA3M28j+TA1N2Gdg33o+Z5Qsky5yJH6Q6vUOHazt2q99VGFFgi20Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761613;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=wG5bvlwEkG6g9TYXFHc+UAhknXHq9bMx1otR3ymdUv4=;
	b=Uh4rBNkCTEF4WmNt6GDeA6xTF2qwHBo8J2dj654cmM8S6v/WOr8C+pDmkSOxcxFeeIud
	 YRhvl3srcO3p7kSS+OeqIin0gFu0p7cj0gJKCXlWlYyq3jKjAriHYFswwyMfoSG2e3z2Z
	 vXlLOXHhB3PmIxBE5EFThlBLQC6e6RgUB51P2hK3yZus3ZlDfiimWH/i5RU8OPNDDHGnX
	 9lwjdkQkVn1yJSpo4QilsCmHd7VazS0H3VhSxv8k4WwI4nWpJhtGNNs+sAbqZg9xIUVAF
	 21ZwK8HEOSIBi4dfjSqMp7nBFt1lZQATVfrmxq2/eG56Odg0IDWHDHhmJelqvXU8tXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E0EDE1F00A06;
	Tue,  8 Dec 2026 20:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761613;
	bh=wG5bvlwEkG6g9TYXFHc+UAhknXHq9bMx1otR3ymdUv4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gOI9LKg/VihjTaVjKsoJJuwMHjg1/7o/Zs0ak08Os5Y2RrRYcgrOxKZC3INFPMBn/
	 jwlhIU1K94/o4zckX+ixt/0Uei9gDe8YNc1vH9eMW9a+n/II5TjYXo/bOBhZoUDAje
	 HSPKkuS79j/0wq/00itL8peENKy5B4hBO3asVPHPNKfN5IiHbxtkXhqdEFDzT0Fx1+
	 3vwy8pV6xTmS+8l7+wM0uyaIoyhYRs14TZlDRfwsrCMaYntWNb6qPBRXicAmaQnePO
	 +0JnAgEQ119UzghyVKp0UVahcV/EwATJ2/Se5TRGy/P3bg2gYUJdN+qNtv4QPJvpMp
	 wunz4ibrXO2nA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 71D9851567;
	Tue,  8 Dec 2026 20:26:52 +0000 (UTC)
From: James Buck via B4 Relay <devnull+jbuck2005.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 15:26:53 -0500
Subject: [PATCH RESEND 2/2] hwmon: (scmi) Keep sensors the platform cannot
 configure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-scmi-cfg-v1-2-d5c3308f348d@gmail.com>
References: <20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com>
In-Reply-To: <20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com>
To: Sudeep Holla <sudeep.holla@kernel.org>, 
 Cristian Marussi <cristian.marussi@arm.com>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Buck <jbuck2005+linux@gmail.com>, 
 Marek Vasut <marek.vasut@mailbox.org>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761611; l=1954;
 i=jbuck2005@gmail.com; s=20261208; h=from:subject:message-id;
 bh=aZcFKkElt+sFzbigFyTRwo3ZkiF+i0FWE1U0hppUZRY=;
 b=i09W7IKS57Lz+whuqNGTnUDY3Eeh5FVbxioRhZhbtNgQGND3hy+dunAfREo4IKch434PM8p0j
 ANycRSAQHPQCyG2biR6bIawj0pKFSOFPJYXJxk7RfECUqMghGPqEsZL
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



