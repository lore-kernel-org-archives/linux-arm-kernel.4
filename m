Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913E3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pufpNEO8;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nD+Zs9Qw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VikFnzXW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0JSYFizek9aso2XFZGB2DwZTWf8jJemt17XQdlKmybo=; b=pufpNEO8+W/k9bXBiFDJWTLe4h
	HQu5xHQGOp03CcNozZu+JpVB5GQxmglj9oYI7zQQqX3djYhsLcxzIyo8NCWrkWV0O6XZFo0HUs1WN
	QYW3Sut7xzUYuxO3x8e9gxE5saTEPLnxYOvkcE0UlWdv+2mHCTOcsSCa8Cr7lPce4UN+jJ1hsks6B
	+Jr2WqiJbXYnrRArGjGGqcQeCc1fWfO0c9cE37PLYyx5RlN5NHSNODQ6rsoa36ITg+qlZiasVjpVS
	h8Fysfk4dm+1Pi1EwFHS7s+Yegb7RtH8+YmNzfMx70jMsd3K+T7J+LzBNt/5/ezLtE2OpmOjoYKvP
	/L537Ihw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1WZ-00000006i7L-3GMX;
	Mon, 14 Dec 2026 08:35:11 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1WX-00000006i6o-1TwP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:35:10 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8BalG1569103
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 08:35:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=0JSYFizek9aso2XFZGB2Dw
	ZTWf8jJemt17XQdlKmybo=; b=nD+Zs9Qwhyz3Gf0x6p5b9RjPKNETIIKfkqexRR
	Yuss+8XRa9D6znLshcC34Mu4hPFqcIsBn9TNQHKeeQ1dA+XAc4pNL5bYaNab+N0x
	vLJflivcX/HW6vr5RVgS7vcjmkCh8f5HDMEav9uLaN4TOnITOWezeUQ+Q8bf518l
	m3Aiug/BSWKamgScnFYWe2O+A7ayYUCShkfytQL2qc2/7elF6AdUQ/T+Cxjd/gEn
	FSGrtueSdNgnBbdaVGFxFSXcnxqvGB10Nw6DBWqk7BnJfZqLTwp6jxyYMKgzddad
	s8Zrd5LptBqhyuaU0g6sHaJ0iyUuntJ3IyloLgmoKNmNsrJw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw02sr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 08:35:08 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f05c68629cso19577375ad.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 00:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797237308; x=1797842108; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0JSYFizek9aso2XFZGB2DwZTWf8jJemt17XQdlKmybo=;
        b=VikFnzXWyQ07ojgNl1GGescdJehlR172dm2Ar9NHDVKtogaQSRlE051sBt8wgVkzkb
         /cLkBTxXe358Qot89v5Pk8OJwaaLi3qLarDBoOtM/4s0xFRg64T6/1tPs65lFbvSljkU
         k61ZhPielSMHed6XTk7d0FsET1k4uecf4U8+ScKMenDryNb5v77ONIsR1IVrxRZaBXzB
         uhMH8o96dR8CzR6kabyCqFbssfjK54aijRL/Vd/T5pa9Gmg3WLTyc5wXF2K8WbTvaPIB
         D5vUbU5NJPchWPlO3tIP+gmO0/alZQ8si/lYsoAaXCBo9fECCbW/fgvU1o3ZFe57xewS
         mz6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237308; x=1797842108;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0JSYFizek9aso2XFZGB2DwZTWf8jJemt17XQdlKmybo=;
        b=J4BeExf55jMiq4+lkxE1ceweFTY8bROH1SCcBAOCI9Wl0bz2Kscr12MOBJAax1fsEp
         k/0UZnCx3r29gPs7niuI59spEoR1vwS+G8WitGh7CLtjqZ6DqSmWowQzsapKub/i7HEq
         sHNa70L6lNCbc6X2Q6Ni7gYZxoIbrbYBOFyHSNBnvSHq4Sjs8qo3SQhUNstXnNHZ3xr3
         bNrCejxsfgTJ3PY+GpNmm2S83C3gxHaLzF4XdNF9UolJWKZw3kUoa26WUhlr+pNZ3c0v
         OFKh65E1+YtsxAuTCzPaHDbjpq1DLBHVQc+jMYoQayhY0xzXp89uWVMj2TQe31vkBPNl
         pa6g==
X-Forwarded-Encrypted: i=1; AL+hErEncSN9DXErfAKuaSRbVkK3gIITMp7rHvT65DEGe7H4uOaTt4mEX3bitvwWgmea/AUmslTDalvmbFFqbflYEY6y@lists.infradead.org
X-Gm-Message-State: AB4q+uHHY3Ec+n8TzpLNhlkuJprdG6aFFSOvuek6zOeVlqrXLWYR2L03
	WXXSN8EyOwKJzN3xTxLlkLq1xqVaHTLgYpFNTJ4UZxWo2wQptfegiBlJhD+bNgJRJ6FS/E4b0to
	0bYq1wwGdjcsDU1R/6eD/EKaQtl7Zjl4LG8lECG2HDCuZhcmZ/6wK7vHgTAwe+8fQSlB4ucX9+t
	SL1amiJ6lBEGPu
X-Gm-Gg: AZFdTZeatcLQGeHkbLENEN8va7nFgSfvqenyIVI4CpqpdKnB53A89dBhYYHGm0T80iq
	klNoOT+ri4U1vCB0l/kEHevtQtZpiAtNEKTdEZThQE0HSCl6GfyeR0YCtDT2/Tjzjo6dgIgdBPr
	RNlaanu4lITuB0LtWzyWrDbtarHv2+pRsDWJeOnzP9KEl3DoJR3PEyL3sIIUF6BufXoJIolVmLD
	Axk+Db63QYq9pjcsfUVIsmgEYoDfaSm1/Smp3zQCfbhU7wQnxVu6HymzL8l5LRs7d/eDAb6eNHF
	7x7rC9LhPT5Ysv3qAJKRC6nGxJFnOLg0kZnDl/6zbirp8Poq4tjp7gBnqryPRQSIgGnl/yrASWQ
	miZTv+g3M7VnbPR1wWuqBQOARJlW4sETSi28xD4F4PT2R91MJbtgh0OTwQ4mX9M9KXNj47O6WIk
	LFFKVbTJrKLaa49AEQRFFWVUdJrNNEyf9PRcOMMStGYjvwupZRqA==
X-Received: by 2002:a17:903:1b6d:b0:2e8:4040:792b with SMTP id d9443c01a7336-2f4a92cf031mr45012815ad.22.1797237307460;
        Mon, 14 Dec 2026 00:35:07 -0800 (PST)
X-Received: by 2002:a17:903:1b6d:b0:2e8:4040:792b with SMTP id d9443c01a7336-2f4a92cf031mr45012565ad.22.1797237306914;
        Mon, 14 Dec 2026 00:35:06 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b70e23sm35494405ad.42.2026.12.14.00.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:35:06 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:34:47 +0800
Subject: [PATCH] stm class: Fix use-after-free of source output on unlink
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-fix-stm-uaf-issue-v1-1-d48393884479@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIACeqH2sC/x2MQQqAMAzAviI9W7BjiPoV8TBm1R6csjoRZH93e
 AwkeUE5CisM1QuRb1E5QgGqK/CbCyujzIXBNKYlQxYXeVCvHZNbUFQTY2up64nJNbOH0p2Ri/Q
 /xynnD2cb5/NjAAAA
To: Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org,
        Jie Gan <jie.gan@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797237303; l=6682;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=yzP9cAhQmIcZghrH4MAlMDFMX2dYIX2pxX1TCKyv1ks=;
 b=+CwCPFi0D3uuwyWIvkrW6+4rDweEFCgnURD6Qy926EdscM8ubu9gMkkovXdjpuEloCE0tHnGf
 1YC2cFz1ObgCb9fji1XN/KVUwdiXswELBkxoq541FbixxvO9a+f+3S8
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: ZnVR8Td6QGc5bqrI8fzloFHc8y1Be5i8
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1faa3c cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=r_4rOH1_koa7cGXtaOMA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: ZnVR8Td6QGc5bqrI8fzloFHc8y1Be5i8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzMyBTYWx0ZWRfX4l4rhRV5UI3G
 HzVGx6LC39LJqOGecYQzzU05G/IU3g66r7ER5/3JSmnOFV1pzFCX7XWRtGkA4VXkEAnPcAMLeGg
 tJC0W8RaFvz+UcJ113HpNjVgd7nktJcEckNppJdBVQGMwmrCjg2ZiGpU42Bwv01pcl+ixRTq908
 Z1o7gh0zrVf2NnCOXseEk0DMritXDUK3C1aNDCjPFYWHSS60r7PkaK9VdpFiqw0gqYniKJ8AanW
 3CtS9jeueBNX4pv1b9qRE7SzuNsFiTm5skapILmEQCJjvfcY8TwZRY7IN2FRV3Eg2CTDpRgv2XR
 9S1STbu6S3zZAzBdmS63RhiLrHnS1GErEHAFe2XURdVtfuJ9Y7E7rUWG8EhYrSQFAgjC7+7k5Ez
 CxekyeIrOZoHyuAFigQmhAr92FjSD+Y2gQe2cZmfBk+O1nTOy4Iz6cTvXGQPaOgI0a8DoEOD6nD
 pGDaH0VnT5ZngselMRw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzMyBTYWx0ZWRfX1sScV6cbVFFs
 hBh4+rjzhVCX6xURsChcYmPAB86Ropf7WY0DpJWpJregbZNmtgUVf3qEPnYwY4kzydV/5csJWIQ
 PeUkdhFcyeEGHqn1hY0eLO7FblMnWww=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_003509_426261_DF01DA64 
X-CRM114-Status: GOOD (  29.91  )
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

__stm_source_link_drop() frees the source's output, including the
protocol driver's private data, before it clears src::link and before
the source's unlink callback stops it from producing data. Nothing
waits for writers already inside stm_source_write() either.

For the ftrace source the export stays registered until the unlink
callback runs, so a trace event fired in that window, including from a
softirq on the same CPU since the spinlocks do not disable BHs, ends up
in the protocol driver's write callback with freed private data. This
was hit with the MIPI OST protocol driver, which is not upstream yet;
p_sys-t frees and dereferences its private data in the same way:

  Internal error: Oops: 0000000096000005 [#1]  SMP
  pc : ost_write+0x64/0x188
  lr : stm_source_write+0x88/0xe0
  Call trace:
   ost_write+0x64/0x188 (P)
   stm_source_write+0x88/0xe0
   stm_ftrace_write+0x28/0x40
   ftrace_exports+0x7c/0xc0
   trace_event_buffer_commit+0x160/0x310

Clear src::link and call the source's unlink callback first, then wait
for any writer that may still be using the output before freeing it:
an RCU grace period for ftrace_exports() callers, which run with
preemption disabled and may have picked up the export before it was
unregistered without having entered the stm_source_srcu read section
yet, and an stm_source_srcu grace period for writers already inside
stm_source_write().

As this now waits for an SRCU grace period, stm_source_link_drop() pins
the stm device with a reference and leaves its SRCU read section before
calling __stm_source_link_drop().

Fixes: 7bd1d4093c2f ("stm class: Introduce an abstraction for System Trace Module devices")
Cc: stable@vger.kernel.org
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
This fixes a use-after-free in the stm class core when an stm_source is
unlinked while it is still producing data.

The issue was observed while testing the MIPI OST protocol driver for
STM [1], which has not been applied upstream yet. With the ftrace
source linked to an STM device using the p_ost protocol and the rwmmio
trace events enabled, re-linking the ftrace source led to a kernel
panic in ost_write(), which read the protocol's private data after
__stm_source_link_drop() had freed it.

The problem is not specific to p_ost: __stm_source_link_drop() frees
the output before the source is unlinked and without waiting for the
writers in flight, so any protocol driver with per-output private data,
such as p_sys-t, is exposed in the same way.

[1] https://lore.kernel.org/all/20251024-p_ost-v4-1-3652a06fd055@oss.qualcomm.com/
---
 drivers/hwtracing/stm/core.c | 70 ++++++++++++++++++++++++++------------------
 1 file changed, 41 insertions(+), 29 deletions(-)

diff --git a/drivers/hwtracing/stm/core.c b/drivers/hwtracing/stm/core.c
index f48c6a8a0654..937eef3208f7 100644
--- a/drivers/hwtracing/stm/core.c
+++ b/drivers/hwtracing/stm/core.c
@@ -1066,13 +1066,13 @@ static int stm_source_link_add(struct stm_source_device *src,
  * If @stm is @src::link, disconnect them from one another and put the
  * reference on the @stm device.
  *
- * Caller must hold stm::link_mutex.
+ * Caller must hold stm::link_mutex and must not be inside a stm_source_srcu
+ * read-side critical section, as this waits for stm_source_srcu readers.
  */
 static int __stm_source_link_drop(struct stm_source_device *src,
 				  struct stm_device *stm)
 {
 	struct stm_device *link;
-	int ret = 0;
 
 	lockdep_assert_held(&stm->link_mutex);
 
@@ -1087,36 +1087,44 @@ static int __stm_source_link_drop(struct stm_source_device *src,
 	 * case, tell the caller to retry.
 	 */
 	if (link != stm) {
-		ret = -EAGAIN;
-		goto unlock;
+		spin_unlock(&src->link_lock);
+		spin_unlock(&stm->link_lock);
+		return -EAGAIN;
 	}
 
-	stm_output_free(link, &src->output);
 	list_del_init(&src->link_entry);
+	rcu_assign_pointer(src->link, NULL);
+
+	spin_unlock(&src->link_lock);
+	spin_unlock(&stm->link_lock);
+
+	/* stop the source from generating any new writes */
+	if (src->data->unlink)
+		src->data->unlink(src->data);
+
+	/*
+	 * Writers may still be using src::output and its protocol private
+	 * data; wait for them before freeing the output. This covers callers
+	 * that picked up the source before it was unlinked but have not yet
+	 * entered the stm_source_srcu read section, such as ftrace_exports()
+	 * which runs with preemption disabled, as well as writers that got
+	 * to stm_source_write() before the link was cleared.
+	 */
+	synchronize_rcu();
+	synchronize_srcu(&stm_source_srcu);
+
+	stm_output_free(link, &src->output);
+
+	if (stm->data->unlink)
+		stm->data->unlink(stm->data, src->output.master,
+				  src->output.channel);
+
 	pm_runtime_mark_last_busy(&link->dev);
 	pm_runtime_put_autosuspend(&link->dev);
 	/* matches stm_find_device() from stm_source_link_store() */
 	stm_put_device(link);
-	rcu_assign_pointer(src->link, NULL);
 
-unlock:
-	spin_unlock(&src->link_lock);
-	spin_unlock(&stm->link_lock);
-
-	/*
-	 * Call the unlink callbacks for both source and stm, when we know
-	 * that we have actually performed the unlinking.
-	 */
-	if (!ret) {
-		if (src->data->unlink)
-			src->data->unlink(src->data);
-
-		if (stm->data->unlink)
-			stm->data->unlink(stm->data, src->output.master,
-					  src->output.channel);
-	}
-
-	return ret;
+	return 0;
 }
 
 /**
@@ -1137,21 +1145,25 @@ static void stm_source_link_drop(struct stm_source_device *src)
 retry:
 	idx = srcu_read_lock(&stm_source_srcu);
 	/*
-	 * The stm device will be valid for the duration of this
-	 * read section, but the link may change before we grab
-	 * the src::link_lock in __stm_source_link_drop().
+	 * The stm device is valid for the duration of this read section;
+	 * pin it so that we can leave the read section before
+	 * __stm_source_link_drop(), which waits for stm_source_srcu readers.
+	 * The link may still change before we grab the src::link_lock.
 	 */
 	stm = srcu_dereference(src->link, &stm_source_srcu);
+	if (stm)
+		get_device(&stm->dev);
+
+	srcu_read_unlock(&stm_source_srcu, idx);
 
 	ret = 0;
 	if (stm) {
 		mutex_lock(&stm->link_mutex);
 		ret = __stm_source_link_drop(src, stm);
 		mutex_unlock(&stm->link_mutex);
+		put_device(&stm->dev);
 	}
 
-	srcu_read_unlock(&stm_source_srcu, idx);
-
 	/* if it did change, retry */
 	if (ret == -EAGAIN)
 		goto retry;

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-fix-stm-uaf-issue-641891e1a0dc

Best regards,
-- 
Jie Gan <jie.gan@oss.qualcomm.com>


