Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432A7606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FaW4J1I3;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfN7KyVh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TB/YwD0Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=M3dRmWTmQTxqsSc8mZ7s5pz2S6WrYCWcbPkhcutwnuQ=; b=FaW4J1I3Q4PvC/
	GB2RLODdd8HY9kWfxoK9g+tyFUebHiQ7T70Yc6RRHcFwaQhPhRjn8DOX9pvKwZEVdc2LZ07phljxa
	tEAMXU6vXTdKofFx8wtH0wjhrG0omjFhv/CSLsvpi1sgXZfM3PvIex8fQZEGVaS7PL4K5RrOVL2ry
	9R+CQXwRRQQmYO3K3BTCHB5YLWo29EpMIqe+ZLoDOauHoiBJ24Tb4ytfej6WnGZfWfmUh5ITA+aXH
	KQbFWuhWGH6sEnP48+bGfYf02mOpIRr+FPbyd8KwHP8nq6XP5S0oaIo+6pHoARRKEMG8+88kWLM8T
	Hk7kYTvT07mBLs4XJ6Pw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxb7-00000003v8L-4AWq;
	Mon, 30 Nov 2026 09:22:57 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxay-00000003v69-42ba
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:22:50 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GNNF2039637
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:22:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M3dRmWTmQTxqsSc8mZ7s5pz2S6WrYCWcbPkhcutwnuQ=; b=YfN7KyVhd5l2u/5k
	iJB0ElkOsTufBIw8DgoZRfTTaAoJ3z0V7cg/Gf6jKJzGw4aOxrrUaIuHLZS+Yv+Z
	OoDFxb5u/hCbLiXKUr+2ftEugQFme0cK0AS+4YV+XZuJ1O2AJvRWxRTWJAm88rlb
	B3gmgoSJcKLsTh3sN17A1nHndrwx9udXh2bh+dpqxzIDLuL9Jg4Q7zAI2I9i9kpT
	asLBG8o864saaX6/P+VcKQDV78tH3kBiCgqc9s0AFUxH5Pg2Iu7wuiTy4fzlLSKl
	crcUvzoHOiOVsQLjOUwoYRF5op91PKLDM7Mvsj+LZO6gsWSRphZOxP7mVnVXE9jL
	lwf7DQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qurxvy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:22:48 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2efa9aea3c0so137588905ad.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796030568; x=1796635368; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3dRmWTmQTxqsSc8mZ7s5pz2S6WrYCWcbPkhcutwnuQ=;
        b=TB/YwD0Y+23J/4tr6x0YduFofgu301AOQDL2J/fJXy4TXBPA73icLwMKrTXINy1VuA
         9NoSIugGLHcySwODKzxyNOu2Q2M1HFG0P25S/nvZIWezL3sP9L2/qIBLb53Y5OyIZy+s
         ckisTiQ3gT+Qzlg7o93lTXcGzMXflYLx56x5vpyj8HpznyEr0Q+15dxTdDaT1P2HtuNK
         r9V5hepcDyPFMOF7qOt8FQVemyVPONBIIxMHmjPqr9j7ghXtUQ0UUqeeWarWUFZQ4ZLM
         hBb0Kb+G3rUMq1x0LDGPWMpDuLfYCTMiNI8WnY+gRGhIL36MavgW7PG1D649tG4zwy6l
         2UPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030568; x=1796635368;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M3dRmWTmQTxqsSc8mZ7s5pz2S6WrYCWcbPkhcutwnuQ=;
        b=dY/H1X8lCZmcFcgwFlvVCUHA7DZ8E3eP/7JybkCMD8/pFci48N4toZj3GsIkbBUUpY
         4JliRccLzVkFujJxhSTQrjCBUbmUEl89kv5da0NMbZvQWqv9ZyuGkKuMpG7cQq4LQCJo
         XxpSChnhSKuSvdZJLo/TfXYrmn3VJ2Dd3Qt2U6ESKK1wVT6gw4uTpSRWZ5n8IP5ekM/d
         phTb3MUxBEqjxU5a6OfleVXJ+VXCXPIPFEnGCLKhqsP719BOvyIbvCm7x5A17fao3NHX
         XkbjpmK0ptFL8LqPHTbkVEeTWtkjNwFfmzdC27lCQXD4fvzTJjkKWd7WpG6J3f+xKk17
         z/dg==
X-Forwarded-Encrypted: i=1; AL+hErFXLr2QMuxN1Y+gVxiSWVQ7TGeD/62fw0azYaYy87wGTGm5tOQfplCZw9Ur9P8azaut957TxfF16jDHqhia1Isd@lists.infradead.org
X-Gm-Message-State: APuU4Z+PnIr7NyxfqvjJrdZiPoZta3y/0lt0mdeyGwkb/bjYhJxxBoHI
	M+1C6TEKtT9aAOALJPbn4cPOGRBHP6l5G8zyuvgx67Zy1kVRvQN2pL1ZfyqzYrGRHHOOE2Xy09B
	p5oax/HdTgYfqIfg/AEM3NlFktje3OUZmTsvQJVeJuIfZxylS5umn1LfNoRwUXrtl0hKCL2wb+r
	w0vA==
X-Gm-Gg: AZFdTZewxYMp3rVqzDGkx8x12OdVHpDUoLFHXbh/GX7PcY66hImxZQuAcm41TO1sr7e
	UA9nVEbsZZlTihqUlET6np1lMkOADU5T+UVzG8yFD1BO0hkyGRSZen+jg1PgsXNX7ojG3himBef
	qxFOfFCAwYTvsewBDe5Vzcou8lnZiGhJqXSwitfPLH+YNTuiqxnPvPHc6eFw/5/xsR5e1Jk06x4
	WSCD2hm9yy4dT4bFNL+KM2jtjrWMyAWlYpBpLMYLTKgNe+8BxJc+osrSskv51rD9AtEpJkRImJ5
	OaiBz6mnTF2DuAlQEHNALBKIHAxFXVzyTC4NDht6F1Kw7tBzNb6LYXBjgL+rGNK8QpnNDxPwwqs
	wocSQSGt1KMtsvWn7AjnQ/MuXK5t26HGNWgxIuAPhJEsswWhbQou5LKDjqva2sJnFApUXDWCNYq
	Nj3sZ/r9YtyXS8jR6tmY+LoOI+olpu2IIcgYI=
X-Received: by 2002:a17:903:440c:b0:2f1:4efb:5636 with SMTP id d9443c01a7336-2f14efb56c4mr18367705ad.61.1796030567826;
        Mon, 30 Nov 2026 01:22:47 -0800 (PST)
X-Received: by 2002:a17:903:440c:b0:2f1:4efb:5636 with SMTP id d9443c01a7336-2f14efb56c4mr18367455ad.61.1796030567368;
        Mon, 30 Nov 2026 01:22:47 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1215d7sm158205475ad.65.2026.11.30.01.22.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:22:46 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:22:25 +0800
Subject: [PATCH 1/2] coresight: tmc: register the crash data interface only
 on probe success
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-fix-tmc-issues-v1-1-fb0893a65bea@oss.qualcomm.com>
References: <20261130-fix-tmc-issues-v1-0-fb0893a65bea@oss.qualcomm.com>
In-Reply-To: <20261130-fix-tmc-issues-v1-0-fb0893a65bea@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Tanmay Jagdale <tanmay@marvell.com>,
        Anil Kumar Reddy <areddy3@marvell.com>,
        Linu Cherian <lcherian@marvell.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        Jie Gan <jie.gan@oss.qualcomm.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796030559; l=1460;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=IgiH6wSV0+ewmHIGNrq1acrlxTiUEtROmF9Gsq2JcYc=;
 b=Ada7rGfu6GGsBBqMFtPt6ZWGuUQmXTfHFycf8fmWjxuhmd9F+Xvu4o7VyBgXrn1o/W5+LOAoE
 tcXO11m14d6AXkWYrUcRgkte4p1JxfFVjnClbtp+T8xk7+KlX/gqX+F
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: orgzgsZWyctWOHv_aZXFeR7HwDk3TZNj
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d4068 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=8bef_DoCLZYuyEFVOhYA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfX5uOqEmsQgiCm
 D6sgKnbWqt2ObuTKGVuBpDk7TI3041XOGreyk9i3Bnmy4uaSHnzPza8zLPmHKwnYYD2+9qrz4kr
 2gigY1Vz9q2nGE2HlIJhf9SOv47BiJDfPP0WHTkq7JK+ZGeaqtjo3kRUuP86GqprXiZI0izvspn
 mSowuZ0OOwUamf5bCC4plGBOOZ/+ppKKsZLkFJYD5VcGdY3t0zcAgQxiIMCVhj1b7PhZRlsWmgT
 q+j4OBXaVBr7GPEcGHUqC1nlAKOmnFR/YJlasIojx/guFbgcNR9232/Dt2E0cjKsFmx5zSItHDn
 Rmm3zHrHA94SbOlTL4ef/JwQ5rUxenDluigDBHR2EarlfCU+U2z8/PASNPI6J+KDqNtnKdGVBfJ
 ivxiaw7+eSWjXFHZGKcFHBHqdCdPZzhujtE4q7C2YGSPRFehIjIjfRiq9i507Ba2GpomFjZSQxD
 ErFvHO8tNdjdS9I5K4Q==
X-Proofpoint-ORIG-GUID: orgzgsZWyctWOHv_aZXFeR7HwDk3TZNj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfX9Y9LAtOqtauO
 a2OkyNderxBdVwYbvIv43JNiEG95MpyN5zwaMjbrdWL9PGG/9A3wbJ6Fwj4KEdrNgRcvwhCPP1x
 J6RUfxllNyjwO0jC530yzD+KbfsuXuQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_012249_016725_CCA5FE5C 
X-CRM114-Status: GOOD (  16.71  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The crash data interface is registered after the out label of
__tmc_probe(), which every error path jumps to. When the probe fails
while the reserved regions hold valid crash data,
is_tmc_crashdata_valid() and tmc_prepare_crashdata() log through
drvdata->csdev, which is then NULL, an error pointer or an unregistered
device, and register_crash_dev_interface() can register a misc device
whose driver data is freed when the probe failure is unwound.

Only register the crash data interface once the probe has succeeded.

Fixes: d58a70bdab57 ("coresight: tmc: Add support for reading crash data")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-f23df7b7-bae5-4fa0-96ef-4e83632058e8
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index 0ef4b817b297..754a9b10b7d2 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -880,10 +880,10 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		goto out;
 	}
 
-out:
 	if (is_tmc_crashdata_valid(drvdata) &&
 	    !tmc_prepare_crashdata(drvdata))
 		register_crash_dev_interface(drvdata, desc.name);
+out:
 	return ret;
 }
 

-- 
2.34.1


