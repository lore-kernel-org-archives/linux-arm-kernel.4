Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C46E9606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 20:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Idss94ol;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7fcJE/J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DE10ytacMweHyzx5qmLIVHUEo3p/Uo2zfEiwsd8oLRM=; b=Idss94olN+OttZIaM0LvJ+vAVL
	9iAuAQKo7Bh3SlnRfXtM/u4z85vvmnhdXwfzC54XQJ94V4ZgyqPjT1kSFkS8fAim3Zmojbd7KfDUu
	eMrfopGYoiLxasp5cnaN58UA16kF8t8r/F+1vd0v7w/TGlZLJ9hdoeQzey0qDcbxSZnFt3K+5u+WL
	sV8w1S2y4PHbg3oHIYnAOd2+fuYax9waUe11EjaZXmMB6hWWU4/RrVGHGhMDKOwCIYZ9p/qyGpLY8
	plGs9PrWc5dNCxcCTXt9x7Rcg591tXarMfwjCRODQDNbe8USKZEZchKnvvzwd6lJtcGThxPSkGZXM
	0oqx5VDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1i0-0000000AFRp-16yh;
	Tue, 08 Dec 2026 20:22:44 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1hy-0000000AFRS-3uZK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 20:22:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 51C7E40106;
	Tue,  8 Dec 2026 20:22:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761362;
	b=1ieSEhAcES5Lr755mZXf35f57f5IuyiSlqrDpq3flX8nZqgPVqhOL7HzhqlGGlUZD6Vq
	 2/sGmY/4LVN2tk1NBOmtGTlI6vwOEcAN+4+0tkH0AbFQoF15knUKWN2XjJlXWPY9Slvlo
	 3D7QRYAVCIO54J9IDwhrOjR1Gywa+S8WhpZp6VeQpX1ksTSlih0gZKUurn0ye8ry40T8T
	 5Rc+ONgZKeixkqVYQytyMRyLYLdYdY7eEd8MULlLB5q5dMRCVDZCxidUQn4II6St4IR5U
	 3X7P65M9XfYwxHwt9NAkWByGPfjNiU8ZNx6jy0HWA4jnx92W6o9GZJCXq1RGRaYSj0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761362;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=DE10ytacMweHyzx5qmLIVHUEo3p/Uo2zfEiwsd8oLRM=;
	b=dWSbLxbazQ5EwfDkQh1gPaeN/NOv5RpWe3OA62G4uNus5mf0/PZKys8veveykrsdoBZe
	 dy8YDed6rze/l25FeqNwOuY1Nv0j+FV9KhjPWb1eW3oIsKh8lDl+bZmPCA0hU+81Fbvt1
	 Z2O8U9tJq5EM/CehzFe/6kjL//KaKGj/VsLNEs/9JYPLnx3D6NdTZS/ukB9p1EaT2FI+7
	 4MGX5ZfGxrVCNr/YfzPb7WNYmmqlbsraN0oEeoAgKwVH35JLqa3F3DW1DDZ7RtMVgpHh4
	 +Tq7F3j4qpvp0XIatUovcW4GObnwd5FODO5vlA6+oxaHuGSQ0h2VPvfIpedoJbJki8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AF0ED1F0092B;
	Tue,  8 Dec 2026 20:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761362;
	bh=DE10ytacMweHyzx5qmLIVHUEo3p/Uo2zfEiwsd8oLRM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=i7fcJE/JRtPBYqbhhRecErz2c1n8LnvQ+MC2IXBN22bMgU334CCy6r+eDOCF8yEOt
	 ZLGd3n2jEpUGaM+2ibz3R2qKNS1yVlT2HPSFnKTkYKxh6aoiWBsFiqxKTHCrFwQL49
	 UXn1Zl23M0VNQNeqwRqScPbPV4DO7ivHtJYmrECwxkF+31ZRbmvyMVLx1irDPXLUqR
	 OBzM6ihafbiHzI6ecNctDj5eCrTHCBHOPdkbeO3y0No14HuDc9IHIgKCJYmaOfCfRP
	 NqEsfqABXy6f+aVn4WBkK3+Md+8wy0Q2q+viuB0YDavvyJphRcB4y11aeJSibhH1zZ
	 Kij/G/L59ul/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 410A051533;
	Tue,  8 Dec 2026 20:22:41 +0000 (UTC)
From: James Buck via B4 Relay <devnull+jbuck2005.gmail.com@kernel.org>
Subject: [PATCH 0/2] hwmon: (scmi) Keep sensors on platforms without
 SENSOR_CONFIG_SET
Date: Tue, 08 Dec 2026 15:22:39 -0500
Message-Id: <20261208-scmi-cfg-v1-0-05705bc92b5b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwML3eLk3Ezd5LR03bTEpBSLJKNEw9RESyWg8oKi1LTMCrBR0bG1tQB
 3SIZ0WgAAAA==
X-Change-ID: 20261208-scmi-cfg-fabd8b2a1ea9
To: Sudeep Holla <sudeep.holla@kernel.org>, 
 Cristian Marussi <cristian.marussi@arm.com>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-hwmon@vger.kernel.or, linux-kernel@vger.kernel.orgg, 
 James Buck <jbuck2005+linux@gmail.com>, stable@vger.kernel.org, 
 Marek Vasut <marek.vasut@mailbox.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761360; l=1939;
 i=jbuck2005@gmail.com; s=20261208; h=from:subject:message-id;
 bh=wibCjZKFlSy67kQYJXa/JtbhzsXx+2C6dDfZBWXm+bg=;
 b=jBQhqJcQqe1nybww8Pwp1FfZv1I/XNOqGRGkKa9D4BqGHWqlHCk53FNECkBp5280Rs1dWXqoT
 apsGIpyKGPQA8vNSRx8IMuK2ctOEux9WvmGOKzaz6CES4V/GLIMo3oj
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since v7.4-rc3 (and 7.3.7 in stable), scmi-hwmon enables every sensor
with SENSOR_CONFIG_SET before it exposes the channel, and leaves the
sensor out when that fails. Platforms whose firmware does not
implement SENSOR_CONFIG_SET (it only exists from version 2.0 of the
sensor protocol) fail it for every sensor, so they lose all of their
SCMI hwmon channels and thermal zones. The thermal zones have been
lost since 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they
can be read"); 68af85b730f9 extended that to the hwmon channels.

The CIX Sky1 firmware on my Orange Pi 6 is such a platform.

Patch 1 makes the sensor protocol ask the platform once, with
PROTOCOL_MESSAGE_ATTRIBUTES, whether SENSOR_CONFIG_SET is there, and
return -EOPNOTSUPP instead of sending it when it is not. Patch 2 keeps
the sensor in scmi-hwmon in that case.

Patch 2 needs patch 1, so it may be simplest to take both through one
tree.

Tested on an Orange Pi 6 (CIX Sky1, sensor protocol 1.0) with 7.3.8:
all 20 SCMI sensors and 13 thermal zones are registered and follow the
load.

Based on v7.4-rc6, as fixes for the current cycle; both patches also
apply to hwmon-next. On Sudeep's for-next/arm_fw/updates, where SCMI
moves to drivers/firmware/arm/scmi/, patch 1 conflicts in one context
line only (devm_kcalloc() vs devm_kzalloc_objs()). I can send a version
on that branch if that is preferred.

---
James Buck (2):
      firmware: arm_scmi: sensors: Report a missing SENSOR_CONFIG_SET
      hwmon: (scmi) Keep sensors the platform cannot configure

 drivers/firmware/arm_scmi/sensors.c | 12 ++++++++++++
 drivers/hwmon/scmi-hwmon.c          |  7 ++++++-
 include/linux/scmi_protocol.h       |  3 ++-
 3 files changed, 20 insertions(+), 2 deletions(-)
---
base-commit: a881f0a88e12fc971c84ea699875540ecc3681e0
change-id: 20261208-scmi-cfg-fabd8b2a1ea9

Best regards,
-- 
James Buck <jbuck2005@gmail.com>



