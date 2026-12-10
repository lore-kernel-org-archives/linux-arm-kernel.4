Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F145606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZvV5zOpm;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cMYDq+le;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M6nqpg3R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YNL6x+GeqsDw87DQEhwJR9/OHn9VEhstH9p0uwLLFc4=; b=ZvV5zOpmbNfN6L
	57h7HACqDfQyhev7vohvVZhD9gVn0vl9MOm1f+VyRRO4VpCDW8hN7qKId6dYt1Oq4eMIJiyWKxGgp
	XpM1e9o5OwZ2J5sMCbOSOQ24gGk8WRCnycjMAANdVlcviLL5WI3CkUR+jzLzffvO8Kjpq7oDev/4e
	s5RKDaFO2Mn/oxqJDBNZkir9CZeCpFTG2HDJ3heBLz94pkkJwcWRJYN479O5xs6hZHy0Ur4WrDWoh
	r+TwBt1qQD9JHT0RK4UhfpX/+pDn4UcLSVxQvy+Q0lCFrZQe1kypHxKK6lJ1dNwz/h1w1K1UNykIR
	Zi2LjKt8mvVsshdwId7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg6R-0000000Fkl0-1I9F;
	Thu, 10 Dec 2026 15:30:39 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg6G-0000000Fke9-0Gux
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:30:29 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADEvxr097734
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:30:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YNL6x+GeqsDw87DQEhwJR9/OHn9VEhstH9p0uwLLFc4=; b=cMYDq+le6/zp/V0J
	3uYDOWGTia8uisbm4roMgzHJne9eVj+EJjtuEUhHF+n2zjeNQ7Pw4hAnqQEdDsGr
	ROlrwbjhH1jCyfMV6Lnc8Ncl6BmrjjV3gQSxE41VuvIiygs3KMYfj3fscM31Rca3
	1nzI2a/BVZwrOJQFGMi1K5vqB2EYTDsg8/YagZty9hZbiYcpuGZquKeihQetM6TG
	sfgBhkMgic2a3B3Vkjsk/jtBkE83X1y/7z/uaN8HriImVdzdkaH7GWD5oeSlCT7S
	k4e3xb8qQBQZMgl8L2V4jakgS2A78FUXmvqkTvMqWrrAteXgo2WHg3j/UlvZQsXE
	Lwxlow==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnghwgw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:30:26 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-990835cec5aso720525241.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 07:30:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916626; x=1797521426; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YNL6x+GeqsDw87DQEhwJR9/OHn9VEhstH9p0uwLLFc4=;
        b=M6nqpg3RMk3tGOxHvP8fRFhvGQXg3YqLSU6bYR/bKeo3hmSK0UHTGYK5qFprV+jp7X
         lXX5j/caLWtOXyVslOGCj2LuoLhjn1FjuaY+Mw3t5ERIENwAE3W8Yu8jpRXhrA/jXVrI
         uMLutKj6dnVrrtAGwPHzgW9y9VXQj/KoBH2KJBwiK7L6z85yArakBvd5iYc38bPJpG6s
         dSiRNZ4GxXoilP5WD35zzGPPpf7E+/pyONMaQsw/4At0jGEufQMEo05UeGnSvvT2c/Yb
         KTMWtlvW2y25yEd3En2aPSwbJVK34BMfAgTFfPJWeDfo/V+w1GIJuagI85AXLMuB6mQa
         PE7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916626; x=1797521426;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YNL6x+GeqsDw87DQEhwJR9/OHn9VEhstH9p0uwLLFc4=;
        b=DAhBBKVpmxI+AFGZc227LxkCoL1GAqb7PtH4W3mY7idX8kpQdafVcajv/H7heQdYNd
         /ihb5YevxDsK7yGF2KP8g4rElcaYCdos8FghrNP/1D7Ykg6gMh2LVycHpCu0XAJRzPUv
         ZC2H41Le8HB4EpkMT9//d7QcKN4IPKfRCwQXPnCFPO1TVqzOML76ERZwmTbGy9uXKbx/
         f1J4vuhkBSe1ddEDZquyKIsqg5t5Mq27XfjG4knuoCCNi24t92y6o/iqry2Lrz+C0yme
         Gc1/CrTNFJm/C+ALKcZYoVrWfrn7Q1qiJFWqdsI1OgcHSPdFf74zQ0t9A71dVmr+xMe9
         Vtsg==
X-Forwarded-Encrypted: i=1; AL+hErE123YDrEGC9NQ5UCubEAN5KWe1e6WdPvJqdcYB1Usbe59541sokpxnjwbWu9Onp3dpEt5ryFIFb0dMhdukWXsx@lists.infradead.org
X-Gm-Message-State: AB4q+uFZ/7wMXWJAeUTfgWuAQWv0paolHX0zJc1yR+TkPJLXjU66DFAY
	x+djDNkNgYK1sbimZhLvHA8e6wYalYkkpYLwSgptGtpdgGYs9XFyyynonupBbEhspsAu7TjxNnm
	mEt1v1+r1FbPyKry9yNOeNb10v/+r+bPPabJC9iwAR612Wd1DLE5JzbCXYlYMdF0ObxiQblnL50
	jxlQ==
X-Gm-Gg: AZFdTZfiI1PCzB23Vk3gvQHkNyc703k8MqYdLDM38hrh6HUsytqElnzLa86kfcy9N4n
	6tp8hjF7qbeadd0o0AZr8lTGzVTGufxRO4CjH4UE0N9tc4U15gm3eCEvyhykFMn7qdXpL+ugOmD
	X0I/MGWJ6M3Ynfw6LUWlbrVqsptyXAcU8pEjQPUGlIRBPUcfqdKGTSAK5c7Onx3yECRkLVYoxGD
	9zQcBObvBMzUMVY4o2sb14RctJdEFOzuNQFol1iNzIqRt1um8hI0pm0f9h/0EYHovebOCZxxFbk
	8dQcSzx2UQX6vc1aI0vUGzo9ZIBPCvw2CyfZAc0vXQyp2nhI7h7N5YrXzIVUSsM56ySNMVRZ8T/
	BDdPASH8r0AEOS2T9tzxrV8uOcl9Xg1r8erpaaCqEeAx7LU3btl8dDm81
X-Received: by 2002:a05:6102:950:b0:7d2:d876:fb3c with SMTP id ada2fe7eead31-7db5bae2810mr1817388137.35.1796916625900;
        Thu, 10 Dec 2026 07:30:25 -0800 (PST)
X-Received: by 2002:a05:6102:950:b0:7d2:d876:fb3c with SMTP id ada2fe7eead31-7db5bae2810mr1817318137.35.1796916625003;
        Thu, 10 Dec 2026 07:30:25 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm8656755f8f.15.2026.12.10.07.30.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:30:24 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:30:11 +0200
Subject: [PATCH v2 2/2] drm/msm/a6xx: Set the GMU up again when restoring
 from hibernation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-2-8926bd171780@oss.qualcomm.com>
References: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com>
In-Reply-To: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=15617;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=6XAm2DDKzeGwXbpboKAL1LsRii5KG1SJ6IsjBUw5N2c=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGsWKmhUenmInQJHbr+n57lO/WBFx0N60jl6iC
 lXicrkdEseJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxrFigAKCRAbX0TJAJUV
 VmW9D/wPX6p7MrpFTRCPgq23lzrJJqLWNOFoU1ZaPDnXVuSe+QbFhqJCLUxUSxEaBCjAmX/T0G6
 TSRVKa7LnANa6ulvitJLZ7N0BnhD8uipaUPbQY6B/Huw+mDq9Gp89HxnJqPkMWeDWPYIxtJDl5U
 U3/3xsRKoW1Y+vYjk/f6XQDuTMnjDGwfcFQ5lfL5IyIdj5bp5qBWFM2Gq82a+zG32XiAFGEELcf
 6g0OGwUV3MkSpQOiBMZEHPg1vWIGwXE13t+7XzVlT3LTNeXRPqZGrT563CTdutHe6S+vpulVsmR
 AiuKnNQzS5MbW7LQ2w6C5YUgogslPJGo3VLkKd9iEcgQivaM/GHuccR7CWqPlUIE8xEMbWl6lo1
 +uxG3F6+MccTHRLXZ67LJwuMp/8XxlrSYjBUWKki0jCtSBEHxBshucLKJjlx9Sk7aBq6OPImDPB
 JyzqDS/9Rfy+oGSPMcJMHfJcQbIQxI1a8/xbb7m6FszIlrwQWenoAecGoBFObJzYrYfNBbIfNBz
 QYArOXcdSXTeLMfG8fqqqgT/L52yg51FEwbg81aBrvC4k/EssCgkVNsNcL5G1UTBv4WWdlEBli3
 o7vOPCQBxZI3LxGJXEwzFhFNKmFQHeqEy5SC5AzvF2ctADNKbQyBqZY+2kPitHVaMiSl9JUrEQx
 7zE/5Faoq6T6Twg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-ORIG-GUID: WXL461z9FQEOMASss1FuGcHrjEimceZx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX/4P+F9hK6b48
 XDiqx6BvEfOWGxuChTIgbOQI0DL8nxuxfEK4y/bjOmJt6QkLqNbWR22Pc1LMIOk8/WVY8SXe9GR
 HEhGVvRy26RMIuYmr/947GD6qHcAdKpQRYvMJfpo1qxrIDYh4tYoV4yWbXAgvSnT1qJlX6jKJ79
 dWSQVL/SZgH/stNLU83JdbkSwFjsn/OUPK6QGNjFxy7tksAJEXghqb7Wny028EWyPJ1izSyD9AI
 SoUBX5jHJDqfeqhbS01UD6HlVhKF9lchUHULNRiCgIPm1cuHZc30smE0YALLJEl6WOnr/ayR3pS
 Jcnimy0VWsdnXuYnL5FaFW3mS1WiZsE/YaaSFlskTNcOwDRxHxfafSZnxy3kqoV9mYaSivngfZd
 ygqsxXwheqc8xjfrn/+Iu+fLFd83nIl0gOV/+H8b0Ppi1hlxECgDcDJYRnX1R7qaFPvEYfY/tLY
 PXmO/p/SSJB87irg6Dw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX8ZeLcrq9hJEG
 Lsmv21hmzr4bU76ik4Ou2FBgtHSqzm9BrD03blqb8pRfUxvxyzRH0P6+VOLRJfgty5wquotr6gf
 1tU70z01/fzYRH5KCQXU5vnmCrf7swk=
X-Proofpoint-GUID: WXL461z9FQEOMASss1FuGcHrjEimceZx
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1ac593 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=n6pRLYCeQq5FDIkaExoA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_073028_309237_0563AD2B 
X-CRM114-Status: GOOD (  29.10  )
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

The GMU puts the RSC to sleep when the GPU is suspended, and remembers
that it has to request the RSC to wake up again on the next resume. A
hibernation image is restored after a power cycle though, and the RSC is
then in whatever state the kernel that loaded the image left it in. If
it was not put to sleep, it does not answer the wakeup request:

  adreno_gmu 3d6c000.gmu: [drm:a6xx_gmu_resume [msm]] *ERROR* Unable to power on the GPU RSC
  adreno_gmu 3d6c000.gmu: [drm:a6xx_gmu_set_oob [msm]] *ERROR* Timeout waiting for GMU OOB set GPU_SET: 0x0
  msm_dpu ae01000.display-controller: [drm:hangcheck_handler [msm]] *ERROR* 44070041: hangcheck detected gpu lockup rb 0!

The first job submitted after the resume hangs, and the compositor is
left with nothing to show.

The rest of what is set up only once may be gone as well: the registers
the secure world programs for the GMU secure init, the RSCC and PDC
sequences that a6xx_gmu_rpmh_init() writes at probe on A6xx and A7xx,
the ACD state sent to the AOSS, and the zap shader.

The restore callbacks also run when hibernation is aborted though,
without a power cycle, and then all of this is still there. So only
flag the restore, and on the next resume, with the GMU clocks on, read
the RSC state: wake it up if it is asleep, otherwise program its
sequence again. Do the secure init again and send the ACD state again,
which is harmless if they survived, and shut the zap shader down before
loading it again, in case it is still there.

Keep the zap shader state per GPU instead of in a static variable, so
that it can be reset, and skip all of this for GPUs with a GMU wrapper.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c      | 167 ++++++++++++++++++++++-------
 drivers/gpu/drm/msm/adreno/a6xx_gmu.h      |   5 +
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c      |  23 +++-
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h      |   5 +
 drivers/gpu/drm/msm/adreno/adreno_device.c |  22 +++-
 drivers/gpu/drm/msm/adreno/adreno_gpu.h    |   2 +
 6 files changed, 180 insertions(+), 44 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 48f61b62b58a..2ef02f092bdd 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -649,20 +649,27 @@ static int a6xx_rpmh_start(struct a6xx_gmu *gmu)
 	return 0;
 }
 
-static void a6xx_rpmh_stop(struct a6xx_gmu *gmu)
+/* The RSC_STATUS0_DRV0 bit telling that the GPU RSC is asleep */
+static u32 a6xx_rsc_sleep_mask(struct a6xx_gmu *gmu)
 {
 	struct a6xx_gpu *a6xx_gpu = container_of(gmu, struct a6xx_gpu, gmu);
 	struct adreno_gpu *adreno_gpu = &a6xx_gpu->base;
-	u32 bitmask = BIT(16);
-	int ret;
-	u32 val;
-
-	if (!test_and_clear_bit(GMU_STATUS_FW_START, &gmu->status))
-		return;
 
 	if (adreno_is_a829(adreno_gpu) || adreno_is_a840(adreno_gpu) ||
 	    adreno_is_a850_family(adreno_gpu))
-		bitmask = BIT(30);
+		return BIT(30);
+
+	return BIT(16);
+}
+
+static void a6xx_rpmh_stop(struct a6xx_gmu *gmu)
+{
+	u32 bitmask = a6xx_rsc_sleep_mask(gmu);
+	int ret;
+	u32 val;
+
+	if (!test_and_clear_bit(GMU_STATUS_FW_START, &gmu->status))
+		return;
 
 	gmu_write(gmu, REG_A6XX_GMU_RSCC_CONTROL_REQ, 1);
 
@@ -681,41 +688,36 @@ static inline void pdc_write(void __iomem *ptr, u32 offset, u32 value)
 	writel(value, ptr + (offset << 2));
 }
 
-static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
+static bool a6xx_gmu_pdc_in_aop(struct adreno_gpu *adreno_gpu)
+{
+	return adreno_is_a650_family(adreno_gpu) || adreno_is_a7xx(adreno_gpu);
+}
+
+/* Program the RSCC and, on older parts, the PDC. They lose it on a power cycle. */
+static void a6xx_gmu_rpmh_program(struct a6xx_gmu *gmu)
 {
 	struct a6xx_gpu *a6xx_gpu = container_of(gmu, struct a6xx_gpu, gmu);
 	struct adreno_gpu *adreno_gpu = &a6xx_gpu->base;
-	struct platform_device *pdev = to_platform_device(gmu->dev);
 	u32 seqmem0_drv0_reg = REG_A6XX_RSCC_SEQ_MEM_0_DRV0;
-	void __iomem *seqptr = NULL;
+	void __iomem *seqptr = gmu->pdc_seq;
+	void __iomem *pdcptr = gmu->pdc;
+	bool pdc_in_aop = a6xx_gmu_pdc_in_aop(adreno_gpu);
 	uint32_t pdc_address_offset;
-	void __iomem *pdcptr;
-	bool pdc_in_aop = false;
 
 	/* On A8x and above, RPMH/PDC configurations are entirely configured in AOP */
 	if (adreno_is_a8xx(adreno_gpu))
 		return;
 
-	pdcptr = devm_platform_ioremap_resource_byname(pdev, "gmu_pdc");
-	if (IS_ERR(pdcptr))
+	if (!pdcptr || (!pdc_in_aop && !seqptr))
 		return;
 
-	if (adreno_is_a650_family(adreno_gpu) ||
-	    adreno_is_a7xx(adreno_gpu))
-		pdc_in_aop = true;
-	else if (adreno_is_a618(adreno_gpu) || adreno_is_a640_family(adreno_gpu))
+	if (adreno_is_a618(adreno_gpu) || adreno_is_a640_family(adreno_gpu))
 		pdc_address_offset = 0x30090;
 	else if (adreno_is_a619(adreno_gpu))
 		pdc_address_offset = 0x300a0;
 	else
 		pdc_address_offset = 0x30080;
 
-	if (!pdc_in_aop) {
-		seqptr = devm_platform_ioremap_resource_byname(pdev, "gmu_pdc_seq");
-		if (IS_ERR(seqptr))
-			return;
-	}
-
 	/* Disable SDE clock gating */
 	gmu_write_rscc(gmu, REG_A6XX_GPU_RSCC_RSC_STATUS0_DRV0, BIT(24));
 
@@ -806,6 +808,32 @@ static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
 	wmb();
 }
 
+static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
+{
+	struct a6xx_gpu *a6xx_gpu = container_of(gmu, struct a6xx_gpu, gmu);
+	struct adreno_gpu *adreno_gpu = &a6xx_gpu->base;
+	struct platform_device *pdev = to_platform_device(gmu->dev);
+	void __iomem *ptr;
+
+	/* On A8x and above, RPMH/PDC configurations are entirely configured in AOP */
+	if (adreno_is_a8xx(adreno_gpu))
+		return;
+
+	ptr = devm_platform_ioremap_resource_byname(pdev, "gmu_pdc");
+	if (IS_ERR(ptr))
+		return;
+	gmu->pdc = ptr;
+
+	if (!a6xx_gmu_pdc_in_aop(adreno_gpu)) {
+		ptr = devm_platform_ioremap_resource_byname(pdev, "gmu_pdc_seq");
+		if (IS_ERR(ptr))
+			return;
+		gmu->pdc_seq = ptr;
+	}
+
+	a6xx_gmu_rpmh_program(gmu);
+}
+
 /*
  * The lowest 16 bits of this value are the number of XO clock cycles for main
  * hysteresis which is set at 0x1680 cycles (300 us).  The higher 16 bits are
@@ -1328,6 +1356,55 @@ static int a6xx_gmu_gxpd_put(struct a6xx_gmu *gmu)
 	return 0;
 }
 
+static int a6xx_gmu_acd_notify(struct a6xx_gmu *gmu);
+
+/*
+ * Restoring a hibernation image usually follows a power cycle, but not always:
+ * an aborted hibernation goes through the restore callbacks as well. Set up on
+ * the next resume what may be lost, and check the state of the RSC then.
+ */
+void a6xx_gmu_restore(struct adreno_gpu *adreno_gpu)
+{
+	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
+
+	if (adreno_has_gmu_wrapper(adreno_gpu))
+		return;
+
+	a6xx_gpu->zap_reload = true;
+	set_bit(GMU_STATUS_RESTORED, &a6xx_gpu->gmu.status);
+}
+
+/* Called with the GMU clocks on, before anything relies on the state below */
+static void a6xx_gmu_restored(struct a6xx_gpu *a6xx_gpu)
+{
+	struct a6xx_gmu *gmu = &a6xx_gpu->gmu;
+	u32 val;
+
+	if (!test_and_clear_bit(GMU_STATUS_RESTORED, &gmu->status))
+		return;
+
+	/*
+	 * The RSC is asleep if it was put to sleep, by us before an aborted
+	 * hibernation or by the kernel that loaded the image, and then it only
+	 * needs to be woken up. If it is not, it went through a power cycle
+	 * and lost its sequence too.
+	 */
+	val = gmu_read_rscc(gmu, REG_A6XX_GPU_RSCC_RSC_STATUS0_DRV0);
+	dev_dbg(gmu->dev, "restored, RSC status %#x\n", val);
+	if (val & a6xx_rsc_sleep_mask(gmu)) {
+		set_bit(GMU_STATUS_PDC_SLEEP, &gmu->status);
+	} else {
+		clear_bit(GMU_STATUS_PDC_SLEEP, &gmu->status);
+		a6xx_gmu_rpmh_program(gmu);
+	}
+
+	/* Redoing these is harmless if they survived */
+	clear_bit(GMU_STATUS_SECURE_INIT, &gmu->status);
+	/* The AOSS assumes ACD to be disabled after a reset */
+	if (gmu->acd_table.enable_by_level)
+		a6xx_gmu_acd_notify(gmu);
+}
+
 int a6xx_gmu_resume(struct a6xx_gpu *a6xx_gpu)
 {
 	struct adreno_gpu *adreno_gpu = &a6xx_gpu->base;
@@ -1353,6 +1430,8 @@ int a6xx_gmu_resume(struct a6xx_gpu *a6xx_gpu)
 	if (ret)
 		goto rpm_put;
 
+	a6xx_gmu_restored(a6xx_gpu);
+
 	ret = a6xx_gmu_secure_init(a6xx_gpu);
 	if (ret)
 		goto disable_clk;
@@ -2041,6 +2120,28 @@ static int a6xx_gmu_pwrlevels_probe(struct a6xx_gmu *gmu)
 	return a6xx_gmu_rpmh_votes_init(gmu);
 }
 
+static int a6xx_gmu_acd_notify(struct a6xx_gmu *gmu)
+{
+	struct a6xx_hfi_acd_table *cmd = &gmu->acd_table;
+	int ret;
+
+	/* Nothing to do if qmp is unavailable, the ACD probe checks it is not needed */
+	if (IS_ERR_OR_NULL(gmu->qmp))
+		return 0;
+
+	/*
+	 * Notify AOSS about the ACD state. AOSS is supposed to assume that ACD is disabled on
+	 * system reset. So it is harmless if we couldn't notify 'OFF' state
+	 */
+	ret = qmp_send(gmu->qmp, "{class: gpu, res: acd, val: %d}", !!cmd->enable_by_level);
+	if (ret && cmd->enable_by_level) {
+		DRM_DEV_ERROR(gmu->dev, "Failed to send ACD state to AOSS\n");
+		return ret;
+	}
+
+	return 0;
+}
+
 static int a6xx_gmu_acd_probe(struct a6xx_gmu *gmu)
 {
 	struct a6xx_gpu *a6xx_gpu = container_of(gmu, struct a6xx_gpu, gmu);
@@ -2094,21 +2195,7 @@ static int a6xx_gmu_acd_probe(struct a6xx_gmu *gmu)
 		return -EINVAL;
 	}
 
-	/* Otherwise, nothing to do if qmp is unavailable */
-	if (IS_ERR_OR_NULL(gmu->qmp))
-		return 0;
-
-	/*
-	 * Notify AOSS about the ACD state. AOSS is supposed to assume that ACD is disabled on
-	 * system reset. So it is harmless if we couldn't notify 'OFF' state
-	 */
-	ret = qmp_send(gmu->qmp, "{class: gpu, res: acd, val: %d}", !!cmd->enable_by_level);
-	if (ret && cmd->enable_by_level) {
-		DRM_DEV_ERROR(gmu->dev, "Failed to send ACD state to AOSS\n");
-		return ret;
-	}
-
-	return 0;
+	return a6xx_gmu_acd_notify(gmu);
 }
 
 static int a6xx_gmu_clocks_probe(struct a6xx_gmu *gmu)
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.h b/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
index b9e966e602e2..8f95e09d7aa4 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
@@ -71,6 +71,8 @@ struct a6xx_gmu {
 	void __iomem *mmio;
 	u32 mmio_offset;
 	void __iomem *rscc;
+	void __iomem *pdc;
+	void __iomem *pdc_seq;
 
 	int hfi_irq;
 	int gmu_irq;
@@ -133,6 +135,8 @@ struct a6xx_gmu {
 #define GMU_STATUS_OOB_PERF_SET 2
 /* To track whether secure world init was done */
 #define GMU_STATUS_SECURE_INIT	3
+/* To check on the next resume whether a hibernation restore power cycled the GMU */
+#define GMU_STATUS_RESTORED	4
 	unsigned long status;
 };
 
@@ -238,6 +242,7 @@ int a6xx_hfi_set_freq(struct a6xx_gmu *gmu, u32 perf_index, u32 bw_index);
 bool a6xx_gmu_gx_is_on(struct adreno_gpu *adreno_gpu);
 bool a7xx_gmu_gx_is_on(struct adreno_gpu *adreno_gpu);
 bool a8xx_gmu_gx_is_on(struct adreno_gpu *adreno_gpu);
+void a6xx_gmu_restore(struct adreno_gpu *adreno_gpu);
 bool a6xx_gmu_sptprac_is_on(struct a6xx_gmu *gmu);
 bool a6xx_gmu_scales_bw(struct a6xx_gmu *gmu);
 void a6xx_sptprac_disable(struct a6xx_gmu *gmu);
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index b28874ef9576..49464a015de9 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -11,6 +11,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/devfreq.h>
+#include <linux/firmware/qcom/qcom_pas.h>
 #include <linux/pm_domain.h>
 #include <linux/soc/qcom/llcc-qcom.h>
 
@@ -1134,15 +1135,28 @@ static int a6xx_ucode_load(struct msm_gpu *gpu)
 
 int a6xx_zap_shader_init(struct msm_gpu *gpu)
 {
-	static bool loaded;
+	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(to_adreno_gpu(gpu));
 	int ret;
 
-	if (loaded)
+	/*
+	 * After a hibernation restore the zap shader is gone if the hardware
+	 * was power cycled, but not if hibernation was aborted. Shut it down
+	 * either way, so that it can be loaded again.
+	 */
+	if (a6xx_gpu->zap_reload) {
+		a6xx_gpu->zap_reload = false;
+		if (a6xx_gpu->zap_loaded) {
+			qcom_pas_shutdown(GPU_PAS_ID);
+			a6xx_gpu->zap_loaded = false;
+		}
+	}
+
+	if (a6xx_gpu->zap_loaded)
 		return 0;
 
 	ret = adreno_zap_shader_load(gpu, GPU_PAS_ID);
 
-	loaded = !ret;
+	a6xx_gpu->zap_loaded = !ret;
 	return ret;
 }
 
@@ -2869,6 +2883,7 @@ const struct adreno_gpu_funcs a6xx_gpu_funcs = {
 	.bus_halt = a6xx_bus_clear_pending_transactions,
 	.mmu_fault_handler = a6xx_fault_handler,
 	.gx_is_on = a6xx_gmu_gx_is_on,
+	.restore = a6xx_gmu_restore,
 };
 
 const struct adreno_gpu_funcs a6xx_gmuwrapper_funcs = {
@@ -2942,6 +2957,7 @@ const struct adreno_gpu_funcs a7xx_gpu_funcs = {
 	.mmu_fault_handler = a6xx_fault_handler,
 	.gx_is_on = a7xx_gmu_gx_is_on,
 	.aqe_is_enabled = a6xx_aqe_is_enabled,
+	.restore = a6xx_gmu_restore,
 };
 
 const struct adreno_gpu_funcs a8xx_gpu_funcs = {
@@ -2981,4 +2997,5 @@ const struct adreno_gpu_funcs a8xx_gpu_funcs = {
 	.mmu_fault_handler = a8xx_fault_handler,
 	.gx_is_on = a8xx_gmu_gx_is_on,
 	.aqe_is_enabled = a6xx_aqe_is_enabled,
+	.restore = a6xx_gmu_restore,
 };
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h b/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
index 703120f49db5..5b8dd138e6da 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
@@ -109,6 +109,11 @@ struct a6xx_gpu {
 	uint64_t preempt_postamble_len;
 	bool postamble_enabled;
 
+	/* The zap shader is loaded in the secure world */
+	bool zap_loaded;
+	/* The zap shader may be gone after a hibernation restore */
+	bool zap_reload;
+
 	struct a6xx_gmu gmu;
 
 	struct drm_gem_object *shadow_bo;
diff --git a/drivers/gpu/drm/msm/adreno/adreno_device.c b/drivers/gpu/drm/msm/adreno/adreno_device.c
index eb96a2b35518..becce6f23930 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_device.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_device.c
@@ -403,8 +403,28 @@ static int adreno_system_resume(struct device *dev)
 	return pm_runtime_force_resume(dev);
 }
 
+static int adreno_system_restore(struct device *dev)
+{
+	struct msm_gpu *gpu = dev_to_gpu(dev);
+	struct adreno_gpu *adreno_gpu;
+
+	if (!gpu)
+		return 0;
+
+	adreno_gpu = to_adreno_gpu(gpu);
+	if (adreno_gpu->funcs->restore)
+		adreno_gpu->funcs->restore(adreno_gpu);
+
+	return adreno_system_resume(dev);
+}
+
 static const struct dev_pm_ops adreno_pm_ops = {
-	SYSTEM_SLEEP_PM_OPS(adreno_system_suspend, adreno_system_resume)
+	.suspend = pm_sleep_ptr(adreno_system_suspend),
+	.resume = pm_sleep_ptr(adreno_system_resume),
+	.freeze = pm_sleep_ptr(adreno_system_suspend),
+	.thaw = pm_sleep_ptr(adreno_system_resume),
+	.poweroff = pm_sleep_ptr(adreno_system_suspend),
+	.restore = pm_sleep_ptr(adreno_system_restore),
 	RUNTIME_PM_OPS(adreno_runtime_suspend, adreno_runtime_resume, NULL)
 };
 
diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
index 5598eb336be2..24647ed2a29e 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
@@ -81,6 +81,8 @@ struct adreno_gpu_funcs {
 	int (*mmu_fault_handler)(void *arg, unsigned long iova, int flags, void *data);
 	bool (*gx_is_on)(struct adreno_gpu *adreno_gpu);
 	bool (*aqe_is_enabled)(struct adreno_gpu *adreno_gpu);
+	/* Called on restore from hibernation, the hardware may have lost its state */
+	void (*restore)(struct adreno_gpu *adreno_gpu);
 };
 
 struct adreno_reglist {

-- 
2.54.0


