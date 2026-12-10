Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3921606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zJY/MlMR;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PRGPCwWh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hlJTofya
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VEO1uPmxqfQx+DMm00odI66O2j+lj7AD7bSec8S91oU=; b=zJY/MlMRV5SsN6
	WOHChSQh4gCncE80seVu5CFVFfTEGmMw5kgDmIJT7B9pi/vAQxHilsER+ZGoQYMpw4dRUQDEDzZpe
	Y7pXUIiHikrkqx421hTPz/wvfA5ZuN41l1zKppD2MKInswhkgFnSI/52xGhh6yLetUMO7trDbTkD/
	/tZAEBt3WNXOv0iT5mgzYJcU9cAeGmrDVhIKxpL65KEcx3rjQWl36kemuIDvy6DxmNUwFXk/V0i8c
	ac81UDCCMxiJVmRmPcVEpjo0pJY3bY41qnHsy4jHqitFkVO9ZlPT+TDG87io5Frl/ABsDIb+spIf5
	X+hHckuc7EeYLvZA78Gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcQ7-0000000EnLv-2rSP;
	Thu, 10 Dec 2026 11:34:43 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcQ5-0000000EnKa-2DDo
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:34:42 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7NmNk097734
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:34:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VEO1uPmxqfQ
	x+DMm00odI66O2j+lj7AD7bSec8S91oU=; b=PRGPCwWhVZ7ah+o0HvhwKtyKXps
	1nGqzlUPNGKAGUbYSI+REgJue3A1V8tYWkwQUmpx3/cYBZwHNPdVxpDEs2+cRdje
	CAiCrm30ctqMP6rDp8RF+sVsoTC7DlcBGS6jz+OaMoYsuUNs+DHUy5OQY6yYx2nP
	mNzJZS2b910V2Er3q/BY8dWcnrQE9VZfmNfe/j5mqTi0G/5wTqd3aw6MTBF+stDF
	/5c71yWYxzB4trerpDn0I33aOPCyITpViHaq7bgtNq0j0gvGjJXZ+OC+/F1YV9pl
	3Qw+1DL+FkgasJi4K5YH+QkQ+5296AiFSfqx3W7ImneQ2asHmqCK4Em9Pbw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnggy7r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:34:40 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0578f1d51so27187665ad.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796902479; x=1797507279; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VEO1uPmxqfQx+DMm00odI66O2j+lj7AD7bSec8S91oU=;
        b=hlJTofyaPaaS6TwENggxDfKWxYry0zstu2gW4kzfdrPyEWmt3Kac1fWjnYbcIfTCBj
         fy0E9jARi4VK9NrYD9G3ghd5rz6NzlCGwjCRGbDG3oP/fe3AzIeuGdqVPwIXFyE8zOJj
         iV/AF4kHe737+s1D7mzMPb3gOoowAKnU80d2SfYORLtxrc1QwQW3WVUoSkSXxWvyMt7O
         Ti0psH4rY003iNCFuMNmEEQt52lzxmmHW5Dua8p7Xjqbp8MmbsJyDIr2OMWtP2J1MCz4
         JxDf2tn05onvsS2ZYPRdCM5C3pISg7vmwbLsWiaJWdgus4WlrnsCH4IANMNsMuZtSU3X
         NNjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902479; x=1797507279;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VEO1uPmxqfQx+DMm00odI66O2j+lj7AD7bSec8S91oU=;
        b=w+2XruXFS0bPe5I3NVdBPGCYTlmKpNudS0qaJg9ns7MJ6XHhFrI02aFmIUVE22OiHB
         W2FZ0VV3AoLbOMbwLwZUD9jE7+o6Cqy5tYYzyDpqVD22GZyhj9GrOYUvEgXba4EDJzJK
         9W/w7lRBw8KnjSPWdkkdj06AgbfCtoJE1rLkg53JRemkKyk89K8eh+rspKsHScPAhJgy
         EgFZx7syKj1EfBFyycWYED5c1IGwPITk5D0J9uzCo4dD6Fkl1rzY7tOMedKtDDsIllvd
         2WeKDWUYxOKzI4IelDzRLCyB+Xmwa1VthFQj40tyT0g/gDEvfh182Rsd5E3PaVGsPouC
         yI1g==
X-Forwarded-Encrypted: i=1; AL+hErEEczcOgA/tTm0boH99XQf4fUQBDQCV9PmEL1J0HMvjJVlVYEi7pAgzJgevP0/LWmrwZ9esZ1fCF6qlKrMA5Fvr@lists.infradead.org
X-Gm-Message-State: AB4q+uE/W41Ib9ZqszbhzazRPVZ84tBnmB4HjeuM6H6AWvDkScMm4WlR
	yoHDDmbSH7G3KG9U5z1GJHQgqxCKnmn9H4Fg1rDYGXNllsm1R2HKmnD+ix3n/+1rO85RnOekot3
	JJvd7Rt3jqFkktxOATW/GZ9+0wEvAtE7je9wFgoo4F43QowymTjQvL2uEl81++88f1+l8jHb/7a
	jVuw==
X-Gm-Gg: AZFdTZeqT3/i67ovmr9edWMYdmutB3Ru6DzEyxmIKM7DqKuAYH/pY1m79/RY6rcVwKp
	qCQdsPTw0Yw7dqLN4YpXLWmZ/SM3LsvIxlxba2N4o7xPVKt5I4C+/F2tp5Tmz7uxughUs1KMCD7
	Jhn0HamP1kHs4ZhG7v/a6m3bTxxuzs6dQyvuPXBDDKtjd7Bfig/HF5whE3daF80e1GsiKG97vQU
	qQOOrYPfyPYXc9HudTFnbGbZK90UaBDHhGELVmDUpEvE3d1KyGKKEyRrX7W1hXgx5a9P1PvaQOu
	+JKEg5Xse0Qy4hG/0Kd/tBL16K47aZPjCW/5b8XxdWLIhvtIp/QMY1HsjM/AQ2NDvgHHBpWOWVC
	5YX/RqkX1YeU+UkQ9fzeWUGpn43Fr7AnaquZX1SV4W/xnXAy9MIeJ9/7HEY0RrjR5PRbEsfklSs
	Ea176aKw==
X-Received: by 2002:a17:903:1b6f:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f42c3ebbafmr61969735ad.19.1796902478757;
        Thu, 10 Dec 2026 03:34:38 -0800 (PST)
X-Received: by 2002:a17:903:1b6f:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f42c3ebbafmr61969535ad.19.1796902478299;
        Thu, 10 Dec 2026 03:34:38 -0800 (PST)
Received: from hyiwei.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c4124bdsm38329545ad.73.2026.12.10.03.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:34:38 -0800 (PST)
From: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        reinette.chatre@intel.com, fenghuay@nvidia.com,
        arm-scmi@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        yin.li@oss.qualcomm.com, Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Subject: [RFC PATCH 2/4] dt-bindings: arm: mpam-msc: Add arm,mpam-fb property
Date: Thu, 10 Dec 2026 19:34:17 +0800
Message-ID: <20261210113420.128-3-huang.yiwei@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: n02JKnPQgnhlmqgOX9w3U9nr_DAS6ABB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX0jS5PBcvktLC
 1HAYcB52jlwGaZl8tgAHDVYSXlm8afqPO50sAkVsZe/T0SkvcWfRL0TdcVWdOX2+nfEqNhWiqlH
 DV+iAMh97z2/62oeZGqABYyUShejwR28UhR9ugrJrnGgegI+n7dOJ4n2Di7RZIm6u3e3RC0J2Tt
 gMlsD8WoZxScqYoxhcQIoJZapKMc5C/H6+dPa5mHniMkMpjrup91FXqIjOZvWMqnvy0pgWjGl0r
 X7d7NZQVVklCINS373gMRYzpiWpeqwWgPKBPHDnV0Kx858whNda17pCptgFfuWPBZ51bd4W1w6y
 /YmgVALP/h25VK7kQ+SzVLie/iCgsQTYf+UtQmHeMEyzLd+Hg667ENRKwLwz5k3zjboQjNEtTgJ
 TPQgrPwjjXcrEzTBgABIYI8rAio811x5RYgROQfdk0PJCRx6mytgSuUWXznRuhlPtAPBX74W/Xc
 HzvkTrdik2+x9ty5vxA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX3+pcNtmWt539
 XSOXt6gi/0lE5P+aledMdZ6Q2R0KOwddLVEYmB6qOBkPd5DCdldIG/nVz5hOUJXX9vLpbHiY3Rg
 vZeuVvdSLN3uHULgFvbdQ3qHPatk9RM=
X-Proofpoint-GUID: n02JKnPQgnhlmqgOX9w3U9nr_DAS6ABB
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1a8e50 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=xHqfYA4cmVth5nbKHggA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_033441_686521_684D2C28 
X-CRM114-Status: GOOD (  15.68  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the 'arm,mpam-fb' property to describe an MSC whose registers are
accessed through the SCMI MPAM protocol. The property contains a phandle
to the SCMI MPAM protocol node and the MSC identifier used by firmware.

Allow MPAM MSC nodes to use 'arm,mpam-fb' in place of 'reg', and add an
example for a firmware-backed MSC.

Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
---
 .../devicetree/bindings/arm/arm,mpam-msc.yaml | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
index b52599b47a1c..78ce166f6692 100644
--- a/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
+++ b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
@@ -27,11 +27,28 @@ properties:
     description: A memory region containing registers as defined in the MPAM
       specification.
 
+  arm,mpam-fb:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    items:
+      - items:
+          - description: phandle to the SCMI MPAM protocol node
+          - description: MSC identifier used by the firmware
+    description:
+      The MSC registers are not memory mapped, but are accessed through
+      firmware using the MPAM Firmware-backed (Fb) profile over SCMI. For more
+      information, see the Arm MPAM-Fb specification (DEN0144).
+
   arm,not-ready-us:
     description: The maximum time in microseconds for monitoring data to be
       accurate after a settings change. For more information, see the
       Not-Ready (NRDY) bit description in the MPAM specification.
 
+oneOf:
+  - required:
+      - reg
+  - required:
+      - arm,mpam-fb
+
 additionalProperties: false
 
 examples:
@@ -59,4 +76,17 @@ examples:
         arm,not-ready-us = <10>;
     };
 
+    L2: cache-controller {
+        compatible = "foo,a-l2-cache", "cache";
+        cache-level = <2>;
+        cache-unified;
+
+        msc {
+            compatible = "arm,mpam-msc";
+            arm,mpam-fb = <&scmi_mpam 0>;
+            arm,not-ready-us = <100>;
+            /* CPU affinity implied by parent cache node  */
+        };
+    };
+
 ...
-- 
2.43.0


