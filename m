Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D1D3606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r2f3RiJ4;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WygcGSpC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WqsUTNbW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pyX2m4PbBcKnMs1NSKPt8iw+QG51NgonAhAvx115dNo=; b=r2f3RiJ45+Mtlul8v1dhC0QYKo
	6Jrt9iahbLt7MK/k7xYjoFMhOiw7GAXAhtrWtsPaS3Y1fVyFSuHcowvXqyiHWZvHnTEwDvEeNynQJ
	cIvrnu+OR3aqBOKdxtTvT0Pr7tQ1GW3e2Vs0fsIPzmnLBtOIszIAAdJznC8vm0TZ/xoIkH5spV17V
	g3kfEnnfUsXSc4DM9LpjCIMvnCn3zaEMbKzUdxvQ3U+T/KP0UVLEfG7bkgw5N91r9i2SKTIEE56CG
	j1vWiSYK9zeMQxNkuI79hOzWne/foV40LsfEJLipqpL26SVQXpSFakhv49OaV8hQZpJzibRFoFmHf
	1PEzfGjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcPy-0000000EnIH-1ihU;
	Thu, 10 Dec 2026 11:34:34 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcPv-0000000EnHq-0DWB
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:34:32 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7OCvu3749396
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:34:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=pyX2m4PbBcKnMs1NSKPt8iw+QG51NgonAhA
	vx115dNo=; b=WygcGSpCfzzOflma+n2jtWTWoF7k3YB9hyjKf+SfQzkDtZQUeMc
	r+qWM03FCyQZ6jSpm85TY112/M3MaQkhpfA8eGf6aThuLgrDoC7De66znNyMqYic
	vyCJhRxX9RKkcDbCkia6sy/avlin5jjhYZ/alwRhj32+NKn1POnIS2XsbS8PavyI
	rtLR1sgmcc7ZNfVORPRvYIpUJVCRHZ46DO3w6u+HxuP0MNH9IJDMGi119nHqeilQ
	lVZA9nwpKxyB1ZY7eqnQUr115eT8gBqVie5bIIrmI9yNiHw0+JaayCjIFvE3iY31
	kNzxNvuE1R+NfsdjSrrZEzVlK79id+i9geA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnpgwtf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:34:29 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f033dc37cfso21929695ad.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796902468; x=1797507268; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pyX2m4PbBcKnMs1NSKPt8iw+QG51NgonAhAvx115dNo=;
        b=WqsUTNbW85uvaMzcIrImRw8D4Why7watFrdw2kNXd0HIgVDlK9wR3PyeCPC3J0HHet
         QzFxdMrc8vPe/Tw3Fx+AagwefB0FTxG/duPeNjWB+d1bjGrbwIjkYluXawZi9lDu7I9w
         78ZsijhQa0ANGGB7+BOfxPKP5E4MOaplRtB6hCsRlC+5JbDW4AAXR36UWZpFZhLn73ox
         nwfzlHYVxgg4STWLmBChYsxSRXiixkhXa4DY8enHKn5Ui7A7Yp74S79h3y8P1tgBW9ed
         h9BCp3CGR2fbP16phZ3B/mffLNLpaeJlX17iYvUqXN8BXobizzpK4HB1e3DP2wVHFo35
         FyJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902468; x=1797507268;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pyX2m4PbBcKnMs1NSKPt8iw+QG51NgonAhAvx115dNo=;
        b=zy44IRm9egB7CkqQgTzraDVdiCwAyARInVESt+J5Ral2HG7YbHYwzDPLzhMZCGGU+i
         0vResgg2GKTFxoEPKG7u6oq2jGvbo0Gz3LVSKN0P7aWaFksejjgV4a1TbSSzG9auBk6m
         QsW7ug+U4W7eMsxt2skuCicEmkQSQ85mOf7PzTNBik+RXgfgJxvfQB8jvU4Ed+UBoWTF
         1dSue8JrOtayd7LAT9+EVwqaXn/vkaUsI+9+GUTGKPQWZHIDETjiCJ0tNBphqXZoLr6j
         nB5S02pAFrpVH98lS6YQMAvK88X0VMqk6NL1b10U+PNrW7ulSjPH58Y66GpOAUslQXiP
         ZR6g==
X-Forwarded-Encrypted: i=1; AL+hErFjJ+5V8XsIwfGYbRA6GAj7wIv5ye9Gjn74GcS1XaxfWQFklKXV6dve9wCJEM8u9wdT996V6DZMrle7F7qYLp7D@lists.infradead.org
X-Gm-Message-State: AB4q+uF+L842zXg+mWUJcGoC6zLgRRMqJ7mCh4UljBXruAs1D9CAPPRo
	Bc1Gkagw5nsGcZy3oMdWtMk6qS9KIZf13Bu/v+DvT5FRttvf5Ghn+f3t510Sk/31F3uxzT9ykFE
	BTQPbcD5YlI6nguAOQrfL7GcwNZZWtkTnd3AXPqvaitSs0ZHYwmKIA9Jf1krh1/DUScDm9c4shS
	HGuQ==
X-Gm-Gg: AZFdTZeHh5F3uAutwWuK8a8zh65S9LmoJIr6crdd5ip6TbNjajirRxync+tLEhelDtb
	DyHb9XKqXUfz+j4EK98GDPs19NHfy6Y721Y2uCZt69b5Gn2Hp3879VS0ZsYGh6EBi9uozwwlMZ1
	ssbFxA467etI7AkYo6qYNjNfJwMCu3KhJ2biJ+06SV/dgg1cRrMR3JvBoxezAdAtl/7ij/KtvPo
	2pRbaO3ehr5S1JRQxtgWhiSvsbeRbmCxomNsbREIPEDSRCh10ZCeetAru+l5hqmT90islFH7HsR
	8x3P4vYR5hUnBgaDuZFXDrlVrTGZu5vT3d4XBr5QgEJ1QlW3FM6rG5jq4kqTiUFP6PyZozspAOe
	61wwX+RU2YGjnabnhxKii8JwBmyPb+iiGcoLnMHUPO0nunVowh5c6wPqRP+hM1u/kHfTxBxB1LJ
	AkaRkJhA==
X-Received: by 2002:a17:903:40c9:b0:2ee:81:1712 with SMTP id d9443c01a7336-2f42c54580amr48945805ad.58.1796902468410;
        Thu, 10 Dec 2026 03:34:28 -0800 (PST)
X-Received: by 2002:a17:903:40c9:b0:2ee:81:1712 with SMTP id d9443c01a7336-2f42c54580amr48945545ad.58.1796902467912;
        Thu, 10 Dec 2026 03:34:27 -0800 (PST)
Received: from hyiwei.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c4124bdsm38329545ad.73.2026.12.10.03.34.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:34:27 -0800 (PST)
From: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        reinette.chatre@intel.com, fenghuay@nvidia.com,
        arm-scmi@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        yin.li@oss.qualcomm.com, Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Subject: [RFC PATCH 0/4] arm_mpam: Add MPAM-Fb support over SCMI
Date: Thu, 10 Dec 2026 19:34:15 +0800
Message-ID: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfXxq8UDiwuviSX
 7m7VlhCvEzMhoyqwELK7z4rW+VMDfQFFERwQZORvhW8PQ32AL2KmHGzszxiTNGG20IYAv1eazw7
 1TcBbAT5K5Oo/NCX7NkezjZcDPlaFB7nEh5V7ie6YLzgTNNmV+2b3MgYovwR1FsV/HwGrKf80pc
 fRmfQz+eKiCju7b9Ws+8K/+dxev9PDLlNjbwEH6+wPNptt8vyZpiP7dOUYii+fu8vUpW9IsliJj
 y9tW3JwH3cbR9flpE3r3rBWuAnh37xuhip6f9SxuCVWeCaPL7eQMbvX6FJKQ6Uu2pGzJIHBcxhY
 ljxUxokFCB72Z+i25PMMhOBP+1jS2VqKKz9+tJB48wYcHrnxrJAsUz3uMQQv/fuSPPaEZ5BTCz7
 23kwGqBwOMlGNVcTD31JRyfpSsN2TmRzxx/tAkt1NuboBjOvh2d62D5Y4xrdHB8FbwPCmcjI9eR
 7siwrA30XV5FnCKgTNQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX/XpKMJ7AlJCf
 S1O/5V/1CRpBNl6LG7qIoU5oPi48dDUGKl9dwrFmVhkhr/d60UwC0oOzT78LcioAKzNR6kgzflx
 dof1pAGGiNMF3xSPvfwpGZEp+7SsD0U=
X-Proofpoint-ORIG-GUID: -Y5OEMjaJHnltm5gGY52hog2EATrAXMj
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1a8e45 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=8rNOQlbNFFdjXNNfj68A:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: -Y5OEMjaJHnltm5gGY52hog2EATrAXMj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1011 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_033431_212131_1BD8C1E8 
X-CRM114-Status: GOOD (  15.31  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Arm MPAM Firmware-backed (Fb) profile (DEN0144) lets the OS access
the registers of MPAM Memory System Components (MSCs) through firmware.

The MPAM driver already supports MPAM-Fb MSCs described by ACPI, using
a PCC channel as the transport. On DeviceTree systems the firmware
implements the profile as SCMI protocol 0x1a instead. This series adds
support for that transport:

 - Patches 1-2 describe the SCMI MPAM protocol node, and add an
   'arm,mpam-fb' property to the MSC binding, referencing that node and
   giving the MSC identifier used by the firmware. An MSC is described
   by either 'reg' or 'arm,mpam-fb'.

 - Patch 3 adds the SCMI MPAM protocol, with the MPAM_MSC_READ and
   MPAM_MSC_WRITE commands.

 - Patch 4 adds an SCMI driver for the protocol to the MPAM driver, and
   routes the register accesses of MSCs with an 'arm,mpam-fb' property
   through it. The PCC path is unchanged.

Patches 2 and 4 are based on the MPAM DeviceTree support series, which is
not merged yet, so this is sent as an RFC:

  https://lore.kernel.org/all/20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com

Patches 1 and 3 do not depend on it. The series is based on v7.4-rc6.

Huang Yiwei (3):
  dt-bindings: firmware: arm,scmi: Add MPAM protocol
  dt-bindings: arm: mpam-msc: Add arm,mpam-fb property
  arm_mpam: Add MPAM-Fb over SCMI transport

James Morse (1):
  firmware: arm_scmi: Add SCMI protocol support for MPAM-Fb

 .../devicetree/bindings/arm/arm,mpam-msc.yaml |  30 ++++
 .../bindings/firmware/arm,scmi.yaml           |  12 ++
 drivers/firmware/arm_scmi/Makefile            |   2 +-
 drivers/firmware/arm_scmi/driver.c            |   2 +
 drivers/firmware/arm_scmi/mpam.c              | 157 ++++++++++++++++++
 drivers/firmware/arm_scmi/protocols.h         |   1 +
 drivers/resctrl/mpam_devices.c                |  39 ++++-
 drivers/resctrl/mpam_fb.c                     | 145 +++++++++++++++-
 drivers/resctrl/mpam_internal.h               |  23 +++
 include/linux/arm_mpam.h                      |   1 +
 include/linux/scmi_protocol.h                 |  16 ++
 11 files changed, 413 insertions(+), 15 deletions(-)
 create mode 100644 drivers/firmware/arm_scmi/mpam.c


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
prerequisite-patch-id: dea7c3ecb6d7a73f606d340e5f9bbaf45bfb9351
prerequisite-patch-id: a1a862d0dba54bfee9960ee48525f09a1e0df036
prerequisite-patch-id: 648c6fa3bc170270daeb71d793ce761ea2645c33
prerequisite-patch-id: 0851f9cf75c8f7c84bc8150105bc885b46d8a8cb
prerequisite-patch-id: c530298351990d54fba91f4a9ae82f998b2a1754
prerequisite-patch-id: 5a7e0ca6c37c76920991e96d56cf71dba57c9765
prerequisite-patch-id: be39bbbdd2063621cb0fb2d8fda832974617394d
-- 
2.43.0


