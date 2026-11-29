Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF63606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 20:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y2A2GEMS;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W4xvoe1g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U9nECSnV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ecfhAzwDgvi7Mldfgtfc90cpm9hNairKqKiH9MMmmDw=; b=y2A2GEMS1YSIhCLOoeyre1WMLs
	c8rkuaMTN8qbr0MkuvgRQO1+ANQx6qYs4Mh0qbs/Aeq08pVhjSScoSIP0KkUlrz6nAvZQmcFPKgNs
	GKf0lmvlEEY7+Vy02ZoD5NPAe/at4fQmyu+WF48JYCmEn4t+SzOl8YPE58IsHOZEb2HintGsR7jFa
	nB9TqsjBERh2YDitLmeygV8z+pF4dL+q00y2Yf+juGLlfi5wt3sqJDBFtvIUhsS8hd5yPYGhmdhHI
	GsK6cZWhO+BTQQjKYEBf+Y3YdQog5hzZJXrw/2qKCl7hWWzVVGPb7Tcs8MSLlm2aBJ8YYzlSUsKh+
	qi2ugWaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXl6v-00000002RSh-40D7;
	Sun, 29 Nov 2026 20:02:57 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXl6q-00000002RRn-0rTU
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 20:02:56 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALGWI2667019
	for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 20:02:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ecfhAzwDgvi7Mldfgtfc90cpm9hNairKqKi
	H9MMmmDw=; b=W4xvoe1gigdlwj16m2g1DbXfuvrRBnYpDwv2n4iUtTYkH4yuZGU
	xYDZzZP4B0lkCxqVpkQnKW3VXx623t1Ha9thC4bZbbCJnEBVmhSeEky8mfjHU2S3
	BOffzJKGdkYF8olOGT1EnHPkE5+ui+vsjpkA8tEkHekdFFIfaYX3SMhv3KOELPOY
	6E599/jsEhvuaK/XIBiT7rCh5ORy7sZYsNVTZxfwXvJZIKcUvjG2dtac/g+uB+Qh
	YnghvkOUJDX8d1okyORVXfI9CgA9khGcSlybmkUF5YTNz4VD+fHbjNrt+M1JqE9v
	Pk5XQ+ZfKZmfd07EUoqov+ajwMMdW7Dkntg==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89bgqk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 20:02:51 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67be4f2f42eso14710911d50.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 12:02:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795982570; x=1796587370; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ecfhAzwDgvi7Mldfgtfc90cpm9hNairKqKiH9MMmmDw=;
        b=U9nECSnVw/eZEAfFUHHDSSLs1RuxeMYux5NxQI+RZl+1MbZt9RUVMNtQfUMp6aJh61
         M+i5aYFAkvPA8iSpc/KeRZIwWqAHIRWvQ+US32A3Iru2F6//48LnhRuUIPCI/l3Jbvl+
         JXjcEQgZE43B8XbR4sel5SxUl06vYfbSaRkaqI5FMWi6yIBME9k/2/1sdkG3wUad4sPz
         U/1sU/j6yXMKbALbplNcPV/Bm3lyiZDhrEtuHelNXtKhxq2vze5ja5yR3GGjHJOvZm4s
         57LiA+g4f3uESMnL9z96PvvHOfyj3RXKWtgrj+xKsYA/OQz0QksrdAKECsnQSdwdk6CF
         GpnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982570; x=1796587370;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ecfhAzwDgvi7Mldfgtfc90cpm9hNairKqKiH9MMmmDw=;
        b=qDSJZkk1EWVfeikTzCOaXpRa09ocMZicJ/SpcDVG9fBHpkfLTT/b1VgbjYTFO0OkL2
         GXGP30SSeC4YTG9cKGGMH0GHl4UmAOmKErvD2/v6E0hO1Q4vaiZqfz+GEFd8CPqzcjz7
         VjqBYRSRUlQdZMiXhCSI/wJCl9TmlhCbBR/h8KnmxGKE7LSEomXPj4Voh0xh5Gvy0w9x
         lI1OBwORHMQmazGSLQd038AHBcAaw9480XutkSRLa9KNSGKrntEHKNyb94nHIRhADzyf
         rAoLShNJWSMKvMcIh7JCEOcdzKY2BZKng0NZnfnhOD4pUSfec2A1EgKmmF6hE5Z0rw+3
         gh5g==
X-Gm-Message-State: APuU4Z/1a5orSDuBpNtmON6cPeiYchOUQYVFVMZdOFwDkW0RcAjKNrpP
	hYRyhWNYwXT32/KgAYX8aBD4iZOA8BfA+EEm5lQkfnEJxZomBHzQnrrt59VdVzWIdW2Rpuloljl
	Rmnsi7SfTcAg7mviZ9drCXTrQFlSnyUZwfzPj7NP0QWykw7jtfnU+9OCeg6+aVYXIWOmwC6SNtI
	j+iQ==
X-Gm-Gg: AZFdTZcJ1xy3qK+kjLxLPC2PQ2RZqdXZSGkPc5gutIbDndzGffjGhj9dc+URqw8BfDa
	i0ZnZy4QtMvASdOoe8EdxzvLpil5Q//wuXNiJFGZxNg7LdRMm5QV4z1bNuWVljwsfEFOFvkH2aP
	fGuLCtxHW4RJrvUlnqtaxWkpz3rL/3OcZjPNfkhUxF1u/usrgsdiRc26BpfuZ0gf+resee4RRRz
	GIuPjtkql92bAFtHDMh8HTGfZ7pawDMjOX1AjgE0VXjM4HeuK6kM0Yw8TR9buBYpts/08n+IuMl
	Ix+1AEqb9aUBq2uIhEDoptOVcwbQkUx2VyY7Q3XSPXOwSIq1DyjPjeNY281vJmZup3dNFYsRgYz
	pvMR4IkFmubjDn4qO2bdM8G2UEEQmta6qF2jHqgoip9YziYvPH8plICfa+f5g18MHOVsSxuSbpl
	fHBc1jtuFdcch/FVlzjmKrSfnI9SKqprV37Yvx44ZTn0cLsn8wAB6RLXcsTD8=
X-Received: by 2002:a05:690e:1388:b0:67c:1cf8:84fc with SMTP id 956f58d0204a3-67df44f731dmr12790939d50.125.1795982570267;
        Sun, 29 Nov 2026 12:02:50 -0800 (PST)
X-Received: by 2002:a05:690e:1388:b0:67c:1cf8:84fc with SMTP id 956f58d0204a3-67df44f731dmr12790907d50.125.1795982569689;
        Sun, 29 Nov 2026 12:02:49 -0800 (PST)
Received: from hu-sawahn-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb38c903sm2362443185a.19.2026.11.29.12.02.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 12:02:48 -0800 (PST)
From: Sawan H N <sawan.n@oss.qualcomm.com>
To: will@kernel.org, mark.rutland@arm.com, anshuman.khandual@arm.com,
        robh@kernel.org
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
        linux-kernel@vger.kernel.org, ganapatrao.kulkarni@oss.qualcomm.com,
        trilok.soni@oss.qualcomm.com, ashok.raj@oss.qualcomm.com,
        jonathan.cameron@oss.qualcomm.com,
        Sawan H N <sawan.n@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH] perf/arm_brbe: fix shift-out-of-bounds in brbinf_get_cycles()
Date: Mon, 30 Nov 2026 01:32:17 +0530
Message-Id: <20261129200217.3193798-1-sawan.n@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: ypbJuJqbeS80bmVa4mh67cyY2feUZjAw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA3OSBTYWx0ZWRfX1WTazhSt11qZ
 E44Du/DX4ltPG8YAAxsb1roiMHQHMcZ3MCF8uGmq+GjLcE0+RlHe5ly93jSuCJycmmov6wgM9+u
 82/GlArbgihc5Qexnh/T+Iac+81QKz8=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0c84eb cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=b4QbMQgcCY26UlbiE5AA:9 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA3OSBTYWx0ZWRfX3tqImixKyg9U
 0gl2E8XqOhiQTmUGiLmgdpbXQur0R8c8MYvbeMQov9y5rAYtBFBHLL2rz31KFXRGWJHSNif3lnV
 t8T6SlDjIEWoYDJeWlK/TJA03CPfeb6Iv/yMP8mhKNdoUg1y2pt7dxGljrjSqdlj6iTK8M1hH7K
 iwTbzSWlcegAel6d/dkV6rikDS31U5KKHZ6IBNPirMvKJvlEntf4hKRBXVdTVxVp8+/p1HjmIc4
 9WHh9iIj/UfHBVtHGDTZIcFUZSv+aPCVhCecImSxc9ZLZkfV4vhce0wEFfb4+XzMTpdH8ILbkNv
 RTqogCREMxLk+KD92efpCoPGJXzh8cs4fZu/XrYl+xTaAosOh8qTo//Vro6gR/LGPtKmGN4xjIp
 ZZoJd/zIYyTFk0Nh6PGIzJNWOGhgQgSS6W2PsbfIiijk+bCtS7T/yAl+K2mDpepNnjKMB4wpsMO
 HOi5tzUw2kG73+wQpNw==
X-Proofpoint-GUID: ypbJuJqbeS80bmVa4mh67cyY2feUZjAw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1011 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290079
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_120252_258350_E9B54D86 
X-CRM114-Status: GOOD (  14.87  )
X-Spam-Score: -1.5 (-)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

brbinf_get_cycles() computes (mant | 0x100) << (exp - 1) in a u32, but
CC_EXP is a 6-bit field, so the shift can reach 62. Shifting by 32 or
more is undefined: UBSAN reports it during "perf record -j any", and
in practice the shift count wraps, so exp == 33 yields a tiny cycle
count instead of a saturated one.

    UBSAN: shift-out-of-bounds in drivers/perf/arm_brbe.c:200:26
    shift exponent 62 is too large for 32-bit type 'unsigned int'

Since (mant | 0x100) is 9 bits, the result exceeds U16_MAX once
exp >= 9. Return U16_MAX for that case before shifting, which bounds
the shift to 7 on the remaining path. The min() clamp is then
redundant and is dropped. Decoding for exp < 9 is unchanged.

Fixes: 58074a0fce66 ("perf: arm_pmuv3: Add support for the Branch Record Buffer Extension (BRBE)")
Cc: stable@vger.kernel.org # 6.17+
Signed-off-by: Sawan H N <sawan.n@oss.qualcomm.com>
Reviewed-by: Ashok Raj <ashok.raj@oss.qualcomm.com>
---
 drivers/perf/arm_brbe.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/arm_brbe.c b/drivers/perf/arm_brbe.c
index 073d14584741..ee096d8eb2e5 100644
--- a/drivers/perf/arm_brbe.c
+++ b/drivers/perf/arm_brbe.c
@@ -187,9 +187,13 @@ static u16 brbinf_get_cycles(u64 brbinf)
 	if (!exp)
 		return mant;
 
+	/* (mant | 0x100) << (exp - 1) exceeds U16_MAX from exp == 9 */
+	if (exp >= 9)
+		return U16_MAX;
+
 	cycles = (mant | 0x100) << (exp - 1);
 
-	return min(cycles, U16_MAX);
+	return cycles;
 }
 
 static int brbinf_get_type(u64 brbinf)
-- 
2.34.1


