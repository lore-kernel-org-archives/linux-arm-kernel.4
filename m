Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 284CA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KfJMSX1C;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pq757h0Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XZROWtxN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5PB2a7reMLaxMtEqA4kPQSf2e+QABWPkjV8NbyoDf4c=; b=KfJMSX1Ct953I/
	tR+UkBBKpipS0gumsvqiND3mSsig+3NMePj6vscUoFo0vUgxw6YS6VfZgU4gosGtHjB5dFvZIJi5a
	2i31VdSoxKDlFmDhB4MzW94ZM6MJKMhupLChtHmSo/1M6zV1jyM0cxCl5dBcaiqeM5VuPAbykqWXY
	Syh4ES+ftzgy3QpPLvbXNfGScaQyYxVj71K2hZ4uyEFmLaw3q/Dq95mCUr/zBPyRw3/VFPBtP0I5w
	wQCWcNSO61D4kpC3L9PphINYAF1RVysIK80ZQZXQgVRp6BqpA7iMDEt7bMYIzKvAfMvKYD8iemrA8
	bhRz/H6FpjDWFxIhCK7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcQ1-0000000EnJP-29H1;
	Thu, 10 Dec 2026 11:34:37 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcPz-0000000EnIR-0dHG
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:34:36 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAR9FH2396612
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:34:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=5PB2a7reMLa
	xMtEqA4kPQSf2e+QABWPkjV8NbyoDf4c=; b=pq757h0ZYM6Q+1ek2QCo0W0mCtb
	XJ3ba0RCadMrrmMakO6id0yUWTHcpZ31tjas77G65S/Kqadjbm5kAbbqdi3x7wAN
	1qEWpoELq3STJctxGsBkNYRSsZ80yMw81I+BR5QkKrFUn20vr8tSHKoZh/Dy9qxy
	OoKlKugkO3AT4FW1+uiTGMVHhiGH0/yslSzGNI6D6LjL8uJwpJfESKLtuVXMMoSM
	ZGdynQP2Yb9lNbpv6hwlqf9YHz726OjgwSZOucIWJSReMm123DJ6LLeOfjSmTVpV
	FnIY8C4JNWuOM0ngoSMYx1eKtMSlGMzFqFxf8hyTBEpt8/osltawJihatYQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n9ffc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:34:34 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f398eed127so25771785ad.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796902474; x=1797507274; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5PB2a7reMLaxMtEqA4kPQSf2e+QABWPkjV8NbyoDf4c=;
        b=XZROWtxNpKYqJ6qmKVZkOrZ3FxICtwxrtu/WHXFzgS89sovS9xTnu2PSMb7IsJ6/Df
         CljAdtEUyWTDOL2Az2uln9uS5ByFPVjKHdCIP7pdNc+yJcXKFbFyrTe8trb4Pyw4Hr6j
         ttiZGaqdKZC2xxMGbHj3aOfPNm0/2nlVUdlSpAYDSUnvifm5gi9QdyjyZMxjOi2My1ND
         ihig8YEAQktKeFjOWEuoIX1ohRoRPQwd9Qmk2Vi94cQcUaH1jBX3c2Ey4CtqRXHKn0j1
         SOvAd5MirV4/HEF4EBCGkbuThfy781m9y8MnEz7JI6h2TDozzfyw4vbt6AldtaQPSA+y
         T0TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902474; x=1797507274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5PB2a7reMLaxMtEqA4kPQSf2e+QABWPkjV8NbyoDf4c=;
        b=d4aorz71hJDeD48PI0pAttvqCOsLZNzaU7qzwybjeJLoS+ek8Wd/3rVo2VNslj2+ST
         9yIScgG/qjBB/OGggFYbMqgm/u1vlMILUmxyGqpWpekY3mnzE2mYLN3rETsDHSlmJ1aP
         481CfyhOoQsur8/qstfMUU7FIR5hSwbzz30BNl6Rz0YRrCgdlRSnBhq4+nTcm2pwCg74
         95LzSVXJTHjcF1+JpB19rt+MFxQqkB5LReD/4sNY2se7zXhq7CfjBkP8Q5E7wjHyChQb
         9PDO0BljY639sqgd7SQqf0yjYrmMwF2Bes7vV7mx+Btm8CuD/Etc1aWcgkTQyCCbDMfr
         /+7w==
X-Forwarded-Encrypted: i=1; AL+hErFe/ea9/MyN+jyN0ryfc19ckuEaMrVOg9O+hJhnV/+xp4oCiozx4+8FrrG+JQviLTjoEaIywNpEcPQCIWF/2rs7@lists.infradead.org
X-Gm-Message-State: AB4q+uG2pa1F5vVgi/KcxfeypvuIbbk85ShWuvdM9mv/TiKtfH+HVIwH
	6tOLP/yVJ0o/JkPHlf7ClMWKb68t/2jedjTvYddIuxZLCEpWqCDHgwuv4jSHjO12T9AIkzsFAOT
	bbGrscTWTKM7LUjVzGqXXYId7GH8RT4Micfh0RpDtcrwPbhaUOChDkuROVgdxYFFrqdE3cL7bAU
	c8XQ==
X-Gm-Gg: AZFdTZdiCdBAjtZ999gTZAbYcXDABalsf5KjcNOCPHt0HafmrZZr3FkzUWfZyYiBqQT
	8STB485tVKYcBRgcOT7Puy14g5RHvYkTVzYZYYQp9qcKJOnidJbvgwNtwCU3q1KhB/l5Z7d/EoA
	BDVR0myqrE2eZiNaGFDJ+144+7AJ2htjpDCYA94SERCxN81JnyupZeVh3doLKK2Ao1ZmabEgrKD
	xB7A1smcXZlMOq6Yz4pPqwpN2vKqqW1Ofp7xEvfU0dKzDxERiAvh9Pxo02iKOMXK0hyF7fSuVEb
	6uKorP5gd6MqoZ6WgczO7S6BiVIUsfDzYftnPTmRZjLlS16bd1lytNsWQSN5vi0WGLR5ob/SqlQ
	/UQbYTghzGZTduYGPVl7MYLjyRC/1cGC/6vVQq44RYtxT1Pkkpd0FIZcB9t05fDPBmySCGKCw2b
	C9b0GVFQ==
X-Received: by 2002:a17:902:c404:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f42c427c46mr58543735ad.40.1796902473584;
        Thu, 10 Dec 2026 03:34:33 -0800 (PST)
X-Received: by 2002:a17:902:c404:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f42c427c46mr58543495ad.40.1796902473095;
        Thu, 10 Dec 2026 03:34:33 -0800 (PST)
Received: from hyiwei.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c4124bdsm38329545ad.73.2026.12.10.03.34.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:34:32 -0800 (PST)
From: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        reinette.chatre@intel.com, fenghuay@nvidia.com,
        arm-scmi@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        yin.li@oss.qualcomm.com, Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Subject: [RFC PATCH 1/4] dt-bindings: firmware: arm,scmi: Add MPAM protocol
Date: Thu, 10 Dec 2026 19:34:16 +0800
Message-ID: <20261210113420.128-2-huang.yiwei@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX8m/Goo/cwrzc
 ZftSBKpMAlkVaNvj60fVE1ZFtxztcz8XVjaHrk21HvdYOmqRj13mfFOJ2/qMzD+9ULKzdsqvgPg
 r7zB8nVTJvTIEe1L8GYP81z0u2VtVdWBdQ59SAfu/p/AD//baPjmRat7pJ5q2tJVDf1VwLEjbJn
 ndRbpbf6Ab/R+l1Q19ABb0QxR7E/Iazp1/joif7dUrTjlIl6CxxYJTFdTKJWu9N09oQeGRdJ2Ea
 OIOp/rNHayFsW7mZfaFv21JK18W4kiB8NTX3pryphlwGQ51TuSFfXF0dYxTyA7VxsQsPDJEQ6Wo
 /wEvn34GAdopFX8avbhgwCjquwjEmzisP3ITfy6dDjCwRCEpB7JOaeT07NM6VbrrTkvpQ1nbNYI
 l/Xt6uxssFP9U2F32Mg/aPvnUssJfLK7/tsef6221G1q+mGAe05Hh3inqhnY/DEuCzv7D074uBE
 0Y5FSD9XD+TavaskDqg==
X-Proofpoint-ORIG-GUID: 3A2UQrA2lUzrosOOjTGXUfiYQb29w05f
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfXymPHv2vtBKzE
 uISoqhcqbGHmp2yZz0NA9hxxUodCSVw+pedDONsS60/1ILqGXUf08gIBA0dtwb5AWUnz7BRJfdo
 9Q9JNqavZhIuG7Ebp/dMhKIRZhYI4uU=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1a8e4a cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=4hTmCEPo4DQlP6uOs5QA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: 3A2UQrA2lUzrosOOjTGXUfiYQb29w05f
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1011 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_033435_193496_6EE93033 
X-CRM114-Status: GOOD (  12.47  )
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

The Arm MPAM Firmware-backed (Fb) profile (DEN0144) defines SCMI protocol
0x1a, which lets the OS access the registers of MPAM Memory System
Components (MSC) through firmware, for MSCs that are not directly
accessible from the OS.

Describe the protocol@1a node, so that MSCs can reference the SCMI
instance that implements the protocol.

Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
---
 .../devicetree/bindings/firmware/arm,scmi.yaml       | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/firmware/arm,scmi.yaml b/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
index 6fc44105f1c3..098ae3f74d3d 100644
--- a/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
+++ b/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
@@ -324,6 +324,18 @@ properties:
     required:
       - reg
 
+  protocol@1a:
+    $ref: '#/$defs/protocol-node'
+    unevaluatedProperties: false
+    description:
+      MPAM Firmware-backed (MPAM-Fb) protocol, used to access the registers
+      of MPAM MSCs that are not memory mapped. The MSCs reference this node
+      with their 'arm,mpam-fb' property.
+
+    properties:
+      reg:
+        const: 0x1a
+
 unevaluatedProperties: false
 
 $defs:
-- 
2.43.0


