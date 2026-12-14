Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F5B606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JzFUzpGI;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ebH7X/C6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jkifR45f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+/p54A/2e4hZFHcid+4VCDQ25Z8tHYviReY8MS3Eaow=; b=JzFUzpGInb0YpU
	vxWzmeWOBbb4K3BrCwAqqT4mi/ZrXghRIvYR6VNdmqNQ9xncA+GoPU8FzJOoYjyaj96pkwI/IiOgF
	JsL85i1lY091xWv+2g7MF9DPRNwNq4cDkcp/aKLNqATvc6Zv6LHRsIHg0HDZQAG6bq7wT9z5BlKJM
	FgQCi90m8+oqKG29eTkx+DrDeTsJ6r3gpXY7JpsZueBvLH2NbWBU5gg+bCaUwDrULQZA+mbEEVK+E
	TRZ2Z91CuwgLxgn8IY3aZHgrByb1zqs/Kg9UJaGH3oIptGorhhubEg+fbe6JJX6W1tRo925CMhSdd
	js8m/UBiHo8sG1v+52mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7V3-00000007wI8-0VLl;
	Mon, 14 Dec 2026 14:58:01 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Uz-00000007wGI-2xoh
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:57:58 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjvBK1132240
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:57:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+/p54A/2e4hZFHcid+4VCDQ25Z8tHYviReY8MS3Eaow=; b=ebH7X/C6LPTqJ0v1
	CCW4lBw8PGPsfodWvssI/UuL7nXIn4ep+WWMDDddo1qZvVxZXP6dd5wwYY/1fjTF
	/2ctYmudPmSFwmKYRz9UoFAfurJmuO2ZKQ83/IDEukXW9TMW1eDiOp7tAAKJ6CAZ
	031Vj/p56uVqZHnYMh6xwwao5qr0VdVxfHsD78h34AWWsttwknzk/PGelc/lqZ/a
	6nIBoSH0432QIZOHXkdJxZs3Fops/d5C+q2V8V8yotG2gXFwNUTgduCTYeS0XeZI
	at1I5HQCg6Eq0kxQUY/kvVT0j9qmh0yM+qz6sLKevXSlGu+5vwiRE7eH2okgUFbX
	Q3ljFQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxphctq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:57:56 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b58410c467so4159160a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:57:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260276; x=1797865076; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+/p54A/2e4hZFHcid+4VCDQ25Z8tHYviReY8MS3Eaow=;
        b=jkifR45fGKozeAr9o6T1UhR/7Y1c2v2rqfGakumrf9rw21BXF+0FkXwgXucbaMXpod
         vMlmbGLJNDSZBhNFn4XDdPFim4Kx4TFiBaoRTHdyPbTi6Cbj6BSgWdTtGMo56JAxgfb+
         SsIdiz097JundpggMPVzf9tjLp+OQ0w/GuFqQ2axlNKdPazWmeo/GWMh6732V6isDoQa
         IzSJoo/luwoxA5l5KmMBin50qere8F4/26zhKhYzowFqOTUsSQAOx1JTbNLae1dEfO44
         Ailc2WTEyDp0MGINnBM7Ls1TuTVwYJEW91Qhet536X4k7RrT2w9D08TK3UNyZjYZ+Tqy
         Ssew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260276; x=1797865076;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+/p54A/2e4hZFHcid+4VCDQ25Z8tHYviReY8MS3Eaow=;
        b=oj+/twKU7DVeMMTrKeyPLdCPR6IgbwfWUSJs+wOnhBbwUNWul7ub675l8SqFDjJxvj
         D2B8YWeYb/ZIowtBraJ7+9ChND6Ad1qil+exj6rQWw4xvVVT15ca+FBvoOcwAPpfrl66
         f47xCranWTNWyKtukK5YPv7V3S7goT26hkVFPQcRzaDtLv2EJFZrUSMGY/aZBORMcxN4
         nW+ZLC+i49bfbgFdlqVSGWJvqx4btglhzg+AhWdbpITQPBl66d4qDCFbtqzuxVuLL4jY
         WgaW9DBhI0eHESjTDcvMAhdTplrgfThtQOpaUh60cpK4aDl6SdhW5W1D46o0KwKIHV5A
         wQ8g==
X-Forwarded-Encrypted: i=1; AL+hErEkRDFPshBfDloggEohQV39vk0l2QEN1c1GtqhswID3Ui4AwgS++ly0G6jhSZLmyMyJWZmTD0HrInZzR7IEOUGF@lists.infradead.org
X-Gm-Message-State: AB4q+uFscPRTLBk5mW684yQ4xZoPo1wcYltBKzkUh4uTpPhfAlXgYSGp
	mfo4BKGbP5K/mnyZGEUs1MxL9VT99+xFDf/ttJuVdABY8SgbvARt/LPpV2bcNkz60Al0Hy0P3YF
	iDGyP478TPgFOTzg8a2CcbelYi2k8qwthd6aeXNDLLr4OVMQFyFDlBF71zBYHZj1OjBGn31ZNXx
	B9jQ==
X-Gm-Gg: AZFdTZfwaGfI6krVBrkLicP1Iwb5HCe8uSyBaJFVYWZcY3L96Mqo0XKszzAiN4nDQ10
	AQobcJwULtvCTgJNIrtv/p377r2VnjdkJkmHY1FvgwtkuD0nmYaLge0pDpoPCajvs56SUS8DDoh
	pvVqseRp3daDHZ0Dthjn4PFkX2Fgi4xqddSKfIzsniVNyQQzALwz0cXw9YoMRnTEmBlEqgKtbdD
	NxNNIvYvHT/1JxHs4ex6nQmNLqU9tllx2GFqJaSaKTsOTAz5keZQXSWpiCC00sEQTR3pQuVp1mB
	lH3hFpmEp/ONXofxFgjEGZhvICYALShrjMe5y8KbQ9J8LLEp/XWsTGYRP+dP3EaPadLhVtDJKVy
	Y4AjzoXElO1XS8c6Iweu2eb5kMgiqC6ZrWJCJiSvoWWyZh98bAz+oLY3e9gjmXd6smMGpIwptky
	VsEvler8osIfva8QEyJ/wm1Pd7cvWfZM8B
X-Received: by 2002:a17:90b:5404:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8e9fe1615mr4478182a91.19.1797260275739;
        Mon, 14 Dec 2026 06:57:55 -0800 (PST)
X-Received: by 2002:a17:90b:5404:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8e9fe1615mr4478144a91.19.1797260275106;
        Mon, 14 Dec 2026 06:57:55 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.57.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:57:54 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:30 +0800
Subject: [PATCH v6 2/6] cacheinfo: Expose the code to generate a cache-id
 from a device_node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-2-d66399ede171@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260233; l=2378;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=cuphFizeBCUAPOmTA5mjgloZDLbPkPyZqyfKN0YBZdI=;
 b=qvXn/BMx2UKVrQWhfXVHeVK0438RHCXj1hSqTNBQmPoL1NSOuHbz+uS+4tqhzi2HEeq030u0Q
 lynF3vV51oRAG4Ez4Kwzfom1F8ncxJiAVgY0WogqXy+9zp/ydNRMS5e
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXyXr4O0aKFOzP
 msXeuNVK4KthUJSrxx5zQvyCFgAaAGtd4zmKjguIknaSPJzt+NzBxcJCPWJ9h77rDTBF/I//eGg
 e93bAeOI8GEjGDiTr6eBCdtLZiLLt8FYP+45UKoVopBDJiLhNAYKUw+va3H6OTXl7vy5yP12/UW
 GQlH1JgB9fOzeQQvexzNgBo1vOLGUnsbgX7Wj9Oxk6rEN5NME0qNlQBT6esJ6ible1ZaEp/txQD
 e4w3KgeoeaywrUG6pGlh4wLjd2IlwLIWQwR69Mf/MnVbfL36a90u8vczOP1IZ3Kq8xCw6TNkP4U
 4BBOsdCU3j6icUfRQIG7lav3Bcb9pN7dJYOlG/xKCiQKG8arIoeGf97Mu1PNsgtabV4xOU96v+0
 F5UW9zY7n/w1I2is/KuK+YpOIOudJ4OIAmvouKaG66fj8+MDchTtlyIrZRT1VCS5kmjlQQiCyyt
 kD/NoEFFfesWUOQ8M6w==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b2003f4 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=NSEGM1D4AEf8_kYA:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=2UMQdz91M6SPgPM9X00A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: o6q6YqAuiG4ECHudKZ53GCCWy6tYK3tY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX50EKK8v9/4S+
 c4sUtMSS7vxwsQkwANyydJCtsWksxiDox/ecZ2tWI/hdI/gKfF3brUnX+pE37bv0Q9OblE4h2Mp
 d4u6a7kSZaVfy7g33IjYJNBwGR7xQlI=
X-Proofpoint-GUID: o6q6YqAuiG4ECHudKZ53GCCWy6tYK3tY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_065757_872834_22E028D3 
X-CRM114-Status: GOOD (  19.40  )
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

From: James Morse <james.morse@arm.com>

The MPAM driver identifies caches by id for use with resctrl. It
needs to know the cache-id when probe-ing, but the value isn't set
in cacheinfo until device_initcall(). Even after device_initcall(),
the cache-id is only available if at least one CPU associated with
the cache is online.

Instead of making the driver wait, expose the code that generates the
cache-id. The parts of the MPAM driver that run early can use this to
set up the resctrl structures before cacheinfo is ready in
device_initcall().

Signed-off-by: James Morse <james.morse@arm.com>
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
---
 drivers/base/cacheinfo.c  | 17 ++++++++++++-----
 include/linux/cacheinfo.h |  1 +
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/base/cacheinfo.c b/drivers/base/cacheinfo.c
index eb8a907f6d50..a4b10f3a9007 100644
--- a/drivers/base/cacheinfo.c
+++ b/drivers/base/cacheinfo.c
@@ -243,8 +243,7 @@ static bool match_cache_node(struct device_node *cpu,
 #define arch_compact_of_hwid(_x)	(_x)
 #endif
 
-static void cache_of_set_id(struct cacheinfo *this_leaf,
-			    struct device_node *cache_node)
+u32 cache_of_calculate_id(struct device_node *cache_node)
 {
 	struct device_node *cpu;
 	u32 min_id = ~0;
@@ -255,15 +254,23 @@ static void cache_of_set_id(struct cacheinfo *this_leaf,
 		id = arch_compact_of_hwid(id);
 		if (FIELD_GET(GENMASK_ULL(63, 32), id)) {
 			of_node_put(cpu);
-			return;
+			return ~0;
 		}
 
 		if (match_cache_node(cpu, cache_node))
 			min_id = min(min_id, id);
 	}
 
-	if (min_id != ~0) {
-		this_leaf->id = min_id;
+	return min_id;
+}
+
+static void cache_of_set_id(struct cacheinfo *this_leaf,
+			    struct device_node *cache_node)
+{
+	u32 id = cache_of_calculate_id(cache_node);
+
+	if (id != ~0) {
+		this_leaf->id = id;
 		this_leaf->attributes |= CACHE_ID;
 	}
 }
diff --git a/include/linux/cacheinfo.h b/include/linux/cacheinfo.h
index 56fa646df0d1..469d490968ac 100644
--- a/include/linux/cacheinfo.h
+++ b/include/linux/cacheinfo.h
@@ -114,6 +114,7 @@ int acpi_get_cache_info(unsigned int cpu,
 #endif
 
 const struct attribute_group *cache_get_priv_group(struct cacheinfo *this_leaf);
+u32 cache_of_calculate_id(struct device_node *np);
 
 /*
  * Get the cacheinfo structure for the cache associated with @cpu at

-- 
2.34.1


