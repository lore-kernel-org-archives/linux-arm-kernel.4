Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D031606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 00:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FwqXS+0s;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wh+RszTx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dozPKMkm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WvnRSde4UOU7nKiOemLnL99984U6K7rX5y5HF9W2vGg=; b=FwqXS+0s8138E/z8Ii1HAznGAd
	RHb8Q9luAv0IB+anvwvC8xqWFlOyEOj+ezNHzRZtSBKr7kFPBhLtJnP0ynjKEsKCJdkj6/1eMymP8
	3dr+V7Gyw6FgxMfqd7c/7VVdUneh+hcv42w8tnNOySP1FBGZth7YKbQXEUzJ1r22RFhShyG4oQgAH
	SpwD2PJfMdfWEodH2fdIWnwqMppwJqaeUKSYPmg4qd+sYwNHRpeLETbZFtqCqPB5IUVWmwNCK+x4p
	/ffg6gcp4/sE0tLGEm52fTg/XmB95jGjhASCDfVJYocZX2OgedXzhLbT650vtedHfn73ehldIaE73
	OkDn3lWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdGbG-00000009Ksm-0rvg;
	Tue, 15 Dec 2026 00:41:02 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdGbD-00000009KrM-2Vde
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 00:41:01 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6vnT1319634
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 00:40:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=WvnRSde4UOU7nKiOemLnL99984U6K7rX5y5
	HF9W2vGg=; b=Wh+RszTx6aDnKeCsY89Ty9PDTPAqmgbRTcF5GGycevFqfLVpEkZ
	NQmv1A2R9IW/PSOI227De4hBfkacS/tAUm1vXdsA/yQlS/K+tOFzew9H7a/y4sSg
	GkfHJxnTSwHkdPt52KLmzUXXlbfuv10XBLd9BIWwUmrw50pZQ0zhsibu1te5Tts9
	eEr/mdAh3evgI/r9Le7HEdP6Z4+Ha4+WPYYplWN8SKSf+MhFkRhl7svQfbx+0gp9
	33KZnoWUdYU2bN0Z/jdPpncJl0SLJ4Q5TVN2cekxlMenWjPdYsz7tpy1yYNAsmTk
	VbpEZm3WIZFnEm4iQaq91HJab6SthI1XvHA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegck6c2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 00:40:56 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso176222eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 16:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797295256; x=1797900056; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WvnRSde4UOU7nKiOemLnL99984U6K7rX5y5HF9W2vGg=;
        b=dozPKMkmSvMLvfb8o2xB9wYoG7blmEo8YMOZVynQMD+EDE+/ajO3rh4mTGFj1jn9mS
         nM/THpi24JEfO9jE+DC8ehN91lmhVLs96Vs2YUzhyq+y3FGCiuqOsb1lw90wT1iRpaQi
         diMx0BbSBeN1pJd/DLnjvBPxGQcIOfd/i/jBULbOxMxYiBv/iIWMjev772dqhDu83CEg
         l2IsNcMzk+/zl2qVD8Up3W7ouQqkqumUl7yDlfh6DOdQCb5ufZ5alb6q/ThTOgDw6WqI
         k/VLCRcxAV9jpN22vsnACrugVWtF5JGSIk+R43A7h/CbO1gz7RtA7PrM7wjthLpS3U87
         0bhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797295256; x=1797900056;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WvnRSde4UOU7nKiOemLnL99984U6K7rX5y5HF9W2vGg=;
        b=cTtGHvk1U8mz6SjangG5MvWu2vImQmo9rg9jRv0BSdneaBiowPX/jLM1Etc+y2PSrn
         qBOwuohhO02pQLY8V/KVQs0I4JuMJwZlLYLLJBv7ykAofz2otwPFF3H4SvGKYaaCTXgE
         flGheuz76gEPxLFIeZsHPmj7cb7wvFbOzAXH3HyBn4gpQaSLKDqLNrmkqKdF4rHLi0zS
         u25ICK7GP1xVN4dwpCozbr8Qz4KgS+SDVep5JftfG7tkVjTSxTp8I4JPtAYjoHRbnW3k
         MGxWc7+4oqM3AKyxmj6DCvU56/Kf8IY7DTJnfjvBA5eMAwkLv8SaYhBi+ts9lq/ITQpk
         tysg==
X-Forwarded-Encrypted: i=1; AL+hErH1AEuhaScrVN0CuRuem7NI5IN0ASeUeTbt/zkbpnY5d5xbFvqQJLUpO2lmemHgJtFoCI9reYh2TYGPGJKK6AFF@lists.infradead.org
X-Gm-Message-State: AB4q+uFhqocyPdFxmJ6PDAme25IXiejlvgt9G8Wsb3OFA+HLviF/RWPK
	zrR1h2QZk/jz4PXonDJGdZuZY1lDMDRJXH+nSdUwveWMt+8YOHdGpARokIOToR9BYjdR/PTOR15
	wQshOZjvLpUjktyKYwsD+xWpAGPwKHx75Ch0ie2eIsJ/gNj3cblKVb6zDtOqZNyHkp90uXqaVxH
	rbzQ==
X-Gm-Gg: AZFdTZcwlltBGAaRRHj4o2qinTXo614Q6N13a0wYwIGYeM+FeaRODVA1LleGj8Way91
	SEFm6wBtKDhOBKNqWKFKRMFlyrDmpFIr0DNESa1sIhUlYRqbw93G4kQcv3DCMjBoc9soDxeg2E/
	SYnXd3lcZJPpysML1VWLdC0y2qwrLcUyAvq3JNLKNDXDFkkPE2oq+bUOXCJLmzVfNvgW9WO57nU
	Xfc+K4zrQZd/ijohHerGG4DHXy2cuaSgOI15Xd5Wrg9r1wsJVdV9kgnaAhZB/iW7+bL1ZlOuowR
	eu8ponj1HaQVcmp/o+djVWtmOE6ugi7vg1AuH/nRcLSuuUVMBL6yxLYmvZtsfKXdCSnYllRBvH2
	R/qWfKus2d1Lbl2s98SQeJlkWPjJm673xbCRMHyX98B0XN+lENnlrcGAhNNryXnYR40OLIYX0Y6
	E2VfBLqfHCN3gbran7DzWvnMT14bjzIaM5hFesvevHaQ+sH8A=
X-Received: by 2002:a05:7300:2144:b0:36f:551:2bd5 with SMTP id 5a478bee46e88-38a40bc18d9mr600389eec.32.1797295255503;
        Mon, 14 Dec 2026 16:40:55 -0800 (PST)
X-Received: by 2002:a05:7300:2144:b0:36f:551:2bd5 with SMTP id 5a478bee46e88-38a40bc18d9mr600333eec.32.1797295254773;
        Mon, 14 Dec 2026 16:40:54 -0800 (PST)
Received: from hu-scheluve-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm467090c88.4.2026.12.14.16.40.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:40:54 -0800 (PST)
From: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>
To: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, bigeasy@linutronix.de,
        clrkwllms@kernel.org, rostedt@goodmis.org, rmk+kernel@armlinux.org.uk,
        laurent.pinchart@ideasonboard.com, chenhuacai@kernel.org,
        abhishek.chauhan@oss.qualcomm.com, hongmei.xu@oss.qualcomm.com,
        lorenzo.bianconi@oss.qualcomm.com, mohd.anwar@oss.qualcomm.com,
        Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>
Subject: [PATCH RFC net-next] net: stmmac: add platform flag to run NAPI in threaded mode
Date: Mon, 14 Dec 2026 16:40:53 -0800
Message-Id: <20261215004053.3250838-1-sagar.cheluvegowda@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: bU6oW0xR0Ui7-4A4uSv_fWhJ1c06oRIR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwMSBTYWx0ZWRfX90cOQaIWQMDx
 02OX9iholS2qE/Ex8Sv4giGUd6xMo47+XFRcHXj7rqB8qdplkmugTDlE6Z81mufEdaZ4tKWPaq3
 zDduS3k1/HQgLL4R0WxNhI+7BoLpUENjU3bxNygyJB9BUSuIW6TGq/6q7YWqDcKPRQuIZU3ATHH
 dV9iQ8MZUg+sCF9fy41pOfcV8xdo3fMot0TLUBXgEl6DxPiFiH3wCOmDaA3thkPtQd1xTAuVnPy
 7QNI/F/qVDJjC1fjIKc/GoNIDIjLbqxT62AXJYA/ACAus5MA4i27c1nYOaCFA9lobYOsnUtBzOG
 L+pM02DDtbUIXtLcauDEi1L9vr9GuuaDDzBzru34faWPC4yfsPxjfJniqyXCuwB+lomtnJDSSVy
 hk/ddJDvu6xH8myN62yhp/8wQjCwQEPJ+0abCeUScw7YUk0k8XSqU5dDV3esoaDCLuit607efLp
 eoJNztfoSb/ZXv4xcdQ==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b208c98 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=Xf3hWbewEMyvRAfn4y4A:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: bU6oW0xR0Ui7-4A4uSv_fWhJ1c06oRIR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwMSBTYWx0ZWRfX6jwQPZ+NQ9ZH
 5a+nONbfcTfGpTN9YjFTvT0LIf6EnfxGn0Fhc+PT6j+unmj8q8qnjWuPHnfqTkZ3wVFhe2YjzTV
 Ab5E+y8zBe2LeQhhh9uzeNBV6bYCTk4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_164059_800094_7B548A9E 
X-CRM114-Status: GOOD (  20.41  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On PREEMPT_RT the "irq/<n>-eth-0" interrupt handlers run as threads,
and softirqs raised from them are processed in that same thread when
bottom halves are re-enabled. Under a high packet rate this appears to
keep the NAPI work concentrated on the few CPUs that service the
interrupts, while the remaining CPUs stay mostly idle.

Running NAPI from per-NAPI kthreads ("napi/<dev>-<n>") makes the poll
work a normal schedulable task, so the scheduler can balance it across
CPUs.

Add STMMAC_FLAG_USE_THREADED_NAPI so platform glue can opt in to
threaded NAPI. When set, call netif_threaded_enable() in probe, after
the NAPI instances are added and before the netdev is registered. NAPI
instances re-created on queue reconfiguration inherit the setting.

This is expected to have the same effect as writing 1 to
/sys/class/net/<if>/threaded; the flag only changes the default for
platforms known to benefit.

Testing on a 10G stmmac-based platform, 6.6.142-rt74 (PREEMPT_RT, not
net-next), UDP TX with 8 parallel iperf3 streams of 1.2 Gbit/s each,
threaded set through the sysfs knob. Throughput is 9.48 Gbit/s in both
cases. The CPU figures below are averages over the run.

Without threaded NAPI, CPUs 15 and 16 spend 60% in softirq and are 13%
idle. With it, each of CPUs 12-17 spends 13-18% in softirq and is
41-47% idle. Total CPU use is about the same (~57% busy over these CPUs
in both cases): the work is redistributed, not reduced. Only TX was
measured.

Signed-off-by: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>
---
QUESTION: kernel flag or sysfs?

Should the threaded NAPI default for this hardware live in the kernel (a
per-platform flag in stmmac), or be left to userspace through the sysfs
knob / netlink napi "threaded" attribute, set by distros/products? If
the latter, I'll drop this change and document the setting for our
product. The patch is illustrative: there is no in-tree user yet, and the
platform glue would come with the platform enablement series.

Caveats:
 - All data is from 6.6.142-rt74, not net-next.
 - Only TX was measured. The platform enables per-channel interrupts, so
   each channel's NAPI work is tied to the CPU servicing that channel's
   interrupt; with bidirectional traffic I expect this to matter more,
   since RX NAPI work could land on a CPU that is already down to ~13%
   idle. This is an expectation, not a measurement.

Test: iperf3 -c <ip> -i1 -u -b1.2G -P8 -p6010 -t100 (UDP TX, 8 streams)

mpstat, threaded=0 (average over the run):

        CPU    %usr   %nice    %sys %iowait    %irq   %soft  %steal  %guest  %gnice   %idle
        all    1.46    0.00   31.38    0.00    0.98   24.72    0.00    0.00    0.00   41.46
         12    3.06    0.00   32.65    0.00    0.00    1.02    0.00    0.00    0.00   63.27
         13    0.94    0.00   36.79    0.00    1.89   16.98    0.00    0.00    0.00   43.40
         14    4.04    0.00   32.32    0.00    1.01    2.02    0.00    0.00    0.00   60.61
         15    0.00    0.00   25.69    0.00    1.83   59.63    0.00    0.00    0.00   12.84
         16    0.00    0.00   25.93    0.00    0.93   60.19    0.00    0.00    0.00   12.96
         17    1.05    0.00   35.79    0.00    0.00    1.05    0.00    0.00    0.00   62.11

mpstat, threaded=1 (average over the run):

        CPU    %usr   %nice    %sys %iowait    %irq   %soft  %steal  %guest  %gnice   %idle
        all    1.32    0.00   37.82    0.00    1.47   16.10    0.00    0.00    0.00   43.28
         12    2.18    0.00   34.95    0.00    0.97   15.29    0.00    0.00    0.00   46.60
         13    0.96    0.00   39.95    0.00    2.15   12.68    0.00    0.00    0.00   44.26
         14    1.66    0.00   36.58    0.00    0.71   17.81    0.00    0.00    0.00   43.23
         15    1.23    0.00   39.71    0.00    2.70   15.44    0.00    0.00    0.00   40.93
         16    0.70    0.00   38.97    0.00    1.41   17.84    0.00    0.00    0.00   41.08
         17    1.18    0.00   36.79    0.00    0.94   17.45    0.00    0.00    0.00   43.63

 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 3 +++
 include/linux/stmmac.h                            | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 889e3975fe1c..d57d84e5994e 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -8327,6 +8327,9 @@ static int __stmmac_dvr_probe(struct device *device,
 	/* Setup channels NAPI */
 	stmmac_napi_add(ndev);
 
+	if (priv->plat->flags & STMMAC_FLAG_USE_THREADED_NAPI)
+		netif_threaded_enable(ndev);
+
 	mutex_init(&priv->lock);
 	mutex_init(&priv->est_lock);
 	rwlock_init(&priv->ptp_lock);
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index a67f1f71eb28..5e8b839e61c7 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -211,6 +211,7 @@ enum dwmac_core_type {
 #define STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY	BIT(14)
 #define STMMAC_FLAG_KEEP_PREAMBLE_BEFORE_SFD	BIT(15)
 #define STMMAC_FLAG_SERDES_SUPPORTS_2500M	BIT(16)
+#define STMMAC_FLAG_USE_THREADED_NAPI		BIT(17)
 
 struct mac_device_info;
 
-- 
2.34.1


