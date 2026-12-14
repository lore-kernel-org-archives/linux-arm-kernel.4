Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6853606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UoGbRIE9;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYYvlPlF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kHuWsl1f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=j0QBjwSu3lqPBZzkI7gDKnWoPd/vRKNWc3CDbwTaIKU=; b=UoGbRIE9T7qE4r
	CljrKnevmyrWU32uEQxaWVkLbOJl6zvCN9fDfrcVgUqfa9hWCZcfPlWHG3jfgP6r9oo10nRhc07Ib
	KPmOirSlzfd9GqyPTqPg2nW7b8aGRWle5jJjBySWJ3Up7a4aKNEODpyUdxhbu0voEZav1WqkMoWRh
	j29RzZb0ruIDJExb7KUjLRt9rNc94HK42FpmwsYfEhHMPM0gs+h5h7cMrUKjNFPdycf5AOn5HDqFa
	tuxSmBZfTvAiM2AqWuV14eMfVjdfJh7ZYkpKS/0sXBcLLHnkt0ivYWpw+V8pEadOnblWxyJKMB/ub
	tOVsVKsC+/qGyR/XboNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7VV-00000007wUe-2dKk;
	Mon, 14 Dec 2026 14:58:29 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7VT-00000007wSp-0lY5
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:58:28 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjx2Y962933
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:58:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j0QBjwSu3lqPBZzkI7gDKnWoPd/vRKNWc3CDbwTaIKU=; b=XYYvlPlFmwMXW3yL
	8CtCfQ0E45OTe6duaKEAqHaT7Ymak4GyLQjlzIPK5OyrXJHM9utzl0hpyVMGlMcI
	IRqDn432qt7HRZG1N4IF+xZUxdTwjf8OsCMEkZjnxoqZlCXGIXFTQT+yQp9oUU/6
	r01vMYsG/8nstphAoTl6L5XI+9ywxfGpmGZnIzwLjFeYV9/DojnJ/KJxW6tXEltO
	6d9iShfUExIBVCLrFUIxlqIDUdzAAZO+uomInZqorK/Nfq2k/4IBE4LhjxV7iiC3
	TW/prZ3OalH109Fde4DtCFzqn+1K+5l/8axAhu3rQqfdEqCYONLWyCuJ48JLdjsQ
	Z2hang==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjr1y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:58:26 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso2377490a91.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260305; x=1797865105; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j0QBjwSu3lqPBZzkI7gDKnWoPd/vRKNWc3CDbwTaIKU=;
        b=kHuWsl1f387qdFN/rYXQuare0VNKjmBaJDcAgmhxU9sSmNBZVOYDX6hi0US6dTTquT
         y2OkrdiwC+mx+M3g0u/mBEVHmHBAClppaW/57NvOZOzFIqjarqgr6Z28YEcp2zzAIk9D
         3DdyIgLR54D241XqbrLr2T2ZeogdmqHiADdQqz+GIe36Rm2H/iC8UIZ+0jA+E+DsZBXE
         yGUy7Bane57Kdd4Tl85hkIuEcFHBbwa8GCXg24NzvOHPGzNhZfykF8lDqxmsK7MCBzpj
         CASh8dO94E00+hayPP/L09i6poDIaMxwy8H8IVqBfEGciqXCdy8NEWlOB2ByzdgkQsAF
         y+yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260305; x=1797865105;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j0QBjwSu3lqPBZzkI7gDKnWoPd/vRKNWc3CDbwTaIKU=;
        b=qymFT4euNsbC+bBSAaIFziCTdFrbJDCIHprclRpvWElvizI9IgFQAc9ecaCt5IH1Hm
         mGUIiyEwYMh6akIhbVrxONvrwf2Qrj26SA+6cyGO+R7c05G27soIYW80rg7BMk4mL/DC
         IS+t0Dpz/KH8nTblONSrJ64Mm7Z0MgN+XKn/JWsCkvt2y6g+SWQ0MDWJAh2p18Su1nUV
         TTgd8V/139Um+l2CISXWDSmLxBrsUkPESjLmAxAdU+bk2BOAIJLnz5GZWJ2wh8ZCU4km
         3nVwmMOA5ZaQvCkuDBMtifgPnhYgqLcm+gapLCjvkne/quABmgdB/TAQ/k/A9BFgO6zm
         FF0w==
X-Forwarded-Encrypted: i=1; AL+hErERCN1vGurcgaa5DZuuj9V3onzGbqp4j3s3RiFfNF2J/rbqre/W9dzSIwnB7rakhagKutgu+gmP81BU87c2l+4b@lists.infradead.org
X-Gm-Message-State: AB4q+uF7Dwy4eOZaWiCUUqm+UM8VqqLN19kuNwW9QEp2ic6zUdCLbOj2
	VsQmXAyTeL/XsiZ4h9yYPYtCEPIy1wuctQURKhRbUQi9X3fruJOUAyQ9p0LSudCQEiwIwk7lk7f
	sAE7mK4+idFx0YSdggIRsw7qxWmhbguP6paEv+gU6v3km9C4ruzvY1KRPxTTOmfBSDWLvFgMpJB
	hQvw==
X-Gm-Gg: AZFdTZdTtrDFkIU0lbmnC04jW0VuJxGl1XdZDhmrL+DsYZ/FMuzEnRd5YyHxQi3iFC0
	nSmZA5nB7qc5o3HhAZpJ2d01naAb0i72lZ7BPvm8DHVABlHrHSTw30RKShghKPXSBOzNsNMiPNj
	ZU00/orU5grY8ynzvENIwKFLEHYR6SnM845tJ+tKqEpSJkcGhwPLefehcCizGYchZUpHGMO62GH
	DMsbfGcbPbk3OaevR5gI5yAfszACNy491YSycClwOLbmSh5XTUx4OkVivZ5K0WSj3JOieu5UBEg
	iHGfxNo73X2LyBJms++bwnA6/va3JP1AYOrqukq4svTXoy6RfIQy2gkf0wHTmJM0DVD6pzcmKdw
	pHZ7CLxTIoMLL107uc5f/vQv3wrw+WtYgLniSjdfUgUbgjFcJGZ42df6y/MG7+HILR6PIZLJkZh
	d2/Z/3h9E/CJ/PHNJVryNpsH9Xi/YINjr4
X-Received: by 2002:a17:90a:c88b:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b8e0746527mr5125118a91.56.1797260304959;
        Mon, 14 Dec 2026 06:58:24 -0800 (PST)
X-Received: by 2002:a17:90a:c88b:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b8e0746527mr5125069a91.56.1797260304383;
        Mon, 14 Dec 2026 06:58:24 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.58.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:58:24 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:32 +0800
Subject: [PATCH v6 4/6] arm_mpam: Add support for memory controller MSC on
 DT platforms
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260235; l=3525;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=lfaFaZ1ZmuoCYCoJBITcs6RxBoQBGwuWNk59RPV/34w=;
 b=DXd/9BbqGwUbf5nsXhsRSRiLdoY7phl7BRltjsy+pJfba7er5Qem6kY7ydnjfw3LZoseFF5aM
 sub/lri/h01AdJUvUlKrvUAE64ox5F6aikPw+ci4wLCQPSyKwyisQxz
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX+v3aQ1UpHa/S
 k0hCz9+abT0+4+2AKudRIeq3fJNrxpqeEsqPtJSolEq6C3OmHx+EtLXJMPl+3nk/cSvvhWecsQt
 jmwS3W2dXAMKSPkcchwM2yoeL3qFgqQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX0+9xB1OEZYgK
 YSkMgJLS+reqLrmrNznwORNzG5tuYKHj+WyeJ7F/CBegbXnYUA9qdvcYnMx38kDyUlSCHQ5IuYz
 T3+xYzVV9T8gOuMMqoFzzOH9OjyB+JnLV+KO4Cc6FvEYFSGD/oIzgWGleebm8lYeGTdutaz7y1J
 lUr1qwnabyZIg7tKc7ZtQjpDpF1vk6tFHHBQyY84yjBtu3JMQxkutsqGXPnE/5mw3ll5/WeQPE+
 6p8Qj4L/M9cXIQSbDpcQHR1KVeP2DD8K5rUlMmh9MVtl4JROQgBdh4TrVcob06ETC4lH65TbSf0
 YILexgGOgcwUcuAeoqa+fxzbz/yGG7gwNh8V0/yZtXi4Ix7LH1tWV+y5iJqZ7eaKwYScQGJU47M
 bb7bwjg9GpJyvxVvazgwumb+4sxsYaorAlGwTG8HFF3DGk6iIdsu9D1f00OM2dAkpUKxuZ8j182
 JH1OXbNbSW8AM2+918Q==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b200412 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=Ikd4Dj_1AAAA:8 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=YM9RNYZJZtWq5EK5GGEA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: V7RydXJfpLH2MCYJlbTfOMnuxZhyjoJi
X-Proofpoint-GUID: V7RydXJfpLH2MCYJlbTfOMnuxZhyjoJi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_065827_359005_56DB3353 
X-CRM114-Status: GOOD (  19.53  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shanker Donthineni <sdonthineni@nvidia.com>

The MPAM DT path only handles cache MSCs. Memory-controller MSCs
cannot be probed yet.

Add support to discover memory-controller MSCs from the device tree:
derive the component id from the NUMA node and create a 'memory' class
RIS, and treat a memory parent as accessible from all CPUs.

Signed-off-by: Shanker Donthineni <sdonthineni@nvidia.com>
[ morse: split out of a bigger patch, added affinity piece ]
Signed-off-by: James Morse <james.morse@arm.com>
[ Yin Li: fix context offset conflicts; use u32 instead of unsigned long
  for component_id and compare against ~0U; drop the arm,mpam-memory
  handling (a phandle to an external memory node), unsupported by
  arm,mpam-msc.yaml ]
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
Tested-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/resctrl/mpam_devices.c | 44 ++++++++++++++++++++++++++++--------------
 1 file changed, 29 insertions(+), 15 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index bc8d45a3a392..51cb7e691e1a 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -366,33 +366,45 @@ static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_node *np,
 				  u8 ris_idx)
 {
 	int err = 0;
-	u32 level = 0;
-	u32 cache_id;
+	u32 class_id = 0;
+	u32 component_id = 0;
 	struct device *dev = &msc->pdev->dev;
+	enum mpam_class_types type = MPAM_CLASS_UNKNOWN;
 	struct device_node *cache __free(device_node) = NULL;
 	struct device_node *parent __free(device_node) = of_get_parent(np);
 
 	if (of_device_is_compatible(parent, "cache")) {
 		cache = of_node_get(parent);
+		type = MPAM_CLASS_CACHE;
+	} else if (of_device_is_compatible(np, "arm,mpam-memory-controller-msc")) {
+		type = MPAM_CLASS_MEMORY;
 	} else {
-		/* For now, only caches are supported */
-		cache = NULL;
-		return err;
-	}
-
-	err = of_property_read_u32(cache, "cache-level", &level);
-	if (err) {
-		dev_err_once(dev, "Failed to read cache-level\n");
+		/*
+		 * For now, only caches and memory controllers are
+		 * supported.
+		 */
 		return err;
 	}
 
-	cache_id = cache_of_calculate_id(cache);
-	if (cache_id == ~0U) {
-		dev_err_once(dev, "Failed to calculate cache-id\n");
-		return -ENOENT;
+	/* Determine the class and component ids, based on type. */
+	if (type == MPAM_CLASS_CACHE) {
+		err = of_property_read_u32(cache, "cache-level", &class_id);
+		if (err) {
+			dev_err_once(dev, "Failed to read cache-level\n");
+			return err;
+		}
+		component_id = cache_of_calculate_id(cache);
+		if (component_id == ~0U) {
+			dev_err_once(dev, "Failed to calculate cache-id\n");
+			return -ENOENT;
+		}
+	} else if (type == MPAM_CLASS_MEMORY) {
+		err = of_node_to_nid(np);
+		component_id = (err == NUMA_NO_NODE) ? 0 : err;
+		class_id = MPAM_CLASS_ID_DEFAULT;
 	}
 
-	return mpam_ris_create(msc, ris_idx, MPAM_CLASS_CACHE, level, cache_id);
+	return mpam_ris_create(msc, ris_idx, type, class_id, component_id);
 }
 
 static int mpam_dt_parse_resources(struct mpam_msc *msc, void *ignored)
@@ -2543,6 +2555,8 @@ static void update_msc_accessibility(struct mpam_msc *msc)
 	} else {
 		if (of_device_is_compatible(parent, "cache"))
 			get_cpumask_from_cache(parent, &msc->accessibility);
+		else if (of_device_is_compatible(parent, "memory"))
+			cpumask_copy(&msc->accessibility, cpu_possible_mask);
 		else
 			dev_err_once(dev, "Cannot determine accessibility of MSC.\n");
 	}

-- 
2.34.1


