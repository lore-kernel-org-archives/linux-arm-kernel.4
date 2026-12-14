Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34105606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 23:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PIkYHIjD;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mzbl5kQE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9P9H0RlPi5Q4kPu0sRcLHkdv1BgTrVHHSrBxC6E9xoY=; b=PIkYHIjDXJ2z1EQjkm27PDQsU8
	J1Rm/N2nphT/rpu/FA06Pu8+op5MXuyIODxny5fLO9i76LfqqNT8cm0ONP1CouucOGMdpIsEHrQ7N
	ENzOPXOqWO1cMY6JAdIeKRzeXlIW/jnUXXICjP/Sb+xJPy7rWFImp/WyPkwSJhBs3nbGc4B3q3d20
	WJZTnSlfU64/jUuhqWxqigLNusQsnf1AKFyyWFxIZB6P/xWAf2KmPNG4N2UTHRSCDBQP/rLKv4Ovm
	Z2dyQK0DrLHUYwmK26rA/hve/vpGCHa1bjd3eplDP37ARjGj96WWSSEUAVwPXCHLk/qhEUrGjOsGl
	9g6kkLfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdF3w-000000096Vc-3Uq3;
	Mon, 14 Dec 2026 23:02:32 +0000
Received: from mail-oa1-x47.google.com ([2001:4860:4864:20::47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdF3s-000000096Uy-30rL
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 23:02:31 +0000
Received: by mail-oa1-x47.google.com with SMTP id 586e51a60fabf-448d51840c4so40453fac.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 15:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797289347; x=1797894147; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9P9H0RlPi5Q4kPu0sRcLHkdv1BgTrVHHSrBxC6E9xoY=;
        b=mzbl5kQEqgnaBmwpBglnJl8AhkgREbCrc0Im2pqOWOEIJ8paobApVc3p8XJDxhzZz5
         Lb+GFqcUbLe04xv2QY7OtzcQgtf/8BTDJgBlA/i220yLet8ZNi9AEs3G5MAdCaoAwo36
         tmCWRWpb9UsbXNVpQKaK5lnenyb6oZvyR9+WUXdhjSH/YsRsOEMf1rNj/cYZnbu/RNgd
         tDhJ2AcbgduUzmhaLtkB6kLRnW2tD0bX/5Vzmvum24cgqKzM7iuP3R4wLcVwb/Lh3GZW
         9QnaN8rjxjGwZuiJto4w1FIzqf5GVMN/+j5/4x0eGwVOpVhtfvhLtUb3wh9KsiJRaOxG
         gL7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289347; x=1797894147;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9P9H0RlPi5Q4kPu0sRcLHkdv1BgTrVHHSrBxC6E9xoY=;
        b=AKangVKDK+1gtAsq8bnilGzg8pP3khtA8FpQBLnIggXY5J4uqt2TUcvDlc1S+yFQYL
         pAiywQfQee1YUP3Krjf+rY3GJnsd1YtvkGZ99wgNOsT1tBrac82rMFU7wjXffDZUwwF/
         SitcrvSFdoZYx24wJJ1hdKLnWXKt5B+HQjlHP3AuPLcOum/HqERcbXor9b+d6kefrN5l
         HsFP+R0loviv+MwwxU+OEg8/SXRZBRjmUh06ZFowTCc2NBS2KMrx9eaRq069zIPzeYKO
         eCa8np3qAyHgDjq2piPI9ZnmOh7SW81TO+l7EirHxY2h2CvvpviVY8RI0mU6Oxnk4I/Y
         bszw==
X-Forwarded-Encrypted: i=1; AL+hErEfKzmIrNRbYgVkuZtco1n2JX8cvTU1HpMGCNSnnqIcFcrtEXKrhxPzAuNrMnV3dp6K8WVdvBuMQYh3C9LTtVrA@lists.infradead.org
X-Gm-Message-State: APuU4Z9BWvSCdfNh1oKfgHO5t5PdAGlOmmG1klAVzHqaYCgbqsoc4zOG
	sr0X2Lp7C+nTiglH/ME4q8fzUFebTdNpzswqppf0YLAafv77eLd3GT5DUuMzsmWzueNcTJofZgX
	ZNNHjLA==
X-Received: from ioru1.prod.google.com ([2002:a5d:83c1:0:b0:9c7:85f4:7637])
 (user=ctshao job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:f00e:b0:70b:9806:c916
 with SMTP id 006d021491bc7-71c623b68f0mr6748949eaf.51.1797289346599; Mon, 14
 Dec 2026 15:02:26 -0800 (PST)
Date: Mon, 14 Dec 2026 15:02:14 -0800
In-Reply-To: <20261208003233.2129953-1-ctshao@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208003233.2129953-1-ctshao@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214230214.1487114-1-ctshao@google.com>
Subject: [PATCH v2] perf vendor events arm64: Add Tegra410 UCF SLC read
 hit/miss metrics
From: Chun-Tse Shao <ctshao@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>
Cc: Besar Wicaksono <bwicaksono@nvidia.com>, Stephane Eranian <eranian@google.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, John Garry <john.garry@linux.dev>, 
	Will Deacon <will@kernel.org>, James Clark <james.clark@linaro.org>, 
	Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@linux.dev>, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Chun-Tse Shao <ctshao@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_150228_770709_BCAA1888 
X-CRM114-Status: GOOD (  10.79  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add L3 (System Level Cache, SLC) inbound read access rate, hit ratio,
and miss ratio metrics to NVIDIA Tegra410's uncore-ucf.json using
UCF_SLC_ACCESS_RD and UCF_SLC_HIT_RD. On Tegra410, the SLC in the
Unified Coherence Fabric (UCF) serves as the per-socket unified L3
cache.

The metrics are placed in MetricGroup "UCF_SLC;l3":

  ucf_slc_rd_access_rate: Inbound read requests per second to SLC (L3).
  ucf_slc_rd_hit_ratio: Inbound read hit ratio to SLC (L3) (%).
  ucf_slc_rd_miss_ratio: Inbound read miss ratio to SLC (L3) (%).

Clamp the denominator of ucf_slc_rd_hit_ratio and ucf_slc_rd_miss_ratio
to max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD) so hit ratio stays <=3D 100% and
miss ratio stays >=3D 0% under counter multiplexing or boundary skew,
while keeping ucf_slc_rd_access_rate on the single event
UCF_SLC_ACCESS_RD.

Signed-off-by: Chun-Tse Shao <ctshao@google.com>
---
Changes in v2:
- Rename ucf_slc_rd_accesses to ucf_slc_rd_access_rate and change its
  ScaleUnit from "1accesses per sec" to "1requests per sec" (Besar).
- Rename ucf_slc_rd_hit_rate and ucf_slc_rd_miss_rate to
  ucf_slc_rd_hit_ratio and ucf_slc_rd_miss_ratio (Besar).
- Clarify BriefDescription and PublicDescription to specify inbound read
  requests to the SLC (L3 cache) (Besar).

v1: https://lore.kernel.org/linux-perf-users/20261208003233.2129953-1-ctsha=
o@google.com/

 .../arch/arm64/nvidia/t410/uncore-ucf.json    | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json b=
/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
index 9cb964f7c53d..6e81834c14f7 100644
--- a/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
+++ b/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
@@ -760,5 +760,32 @@
         "BriefDescription": "Average SLC-to-memory write bandwidth for rem=
ote memory, for traffic initiated by a remote socket.",
         "PublicDescription": "Average SLC-to-memory write bandwidth for re=
mote memory, for traffic initiated by a remote socket. Includes write-backs=
, attributed as described for UCF_SLC_WB. Data-bearing snoop responses to e=
victions by a home SLC in another socket or a connected GPU's GL2 are not c=
ounted (see UCF_SLC_WB).",
         "Unit": "nvidia_ucf_pmu_"
+    },
+    {
+        "MetricName": "ucf_slc_rd_access_rate",
+        "MetricGroup": "UCF_SLC;l3",
+        "MetricExpr": "d_ratio(UCF_SLC_ACCESS_RD, duration_time)",
+        "ScaleUnit": "1requests per sec",
+        "BriefDescription": "Average rate of inbound read requests to the =
SLC (L3 cache).",
+        "PublicDescription": "Average rate of inbound read requests to the=
 SLC (L3 cache), in requests per second, across all sources and destination=
s. On Tegra410, the SLC in the UCF serves as the per-socket unified L3 cach=
e.",
+        "Unit": "nvidia_ucf_pmu_"
+    },
+    {
+        "MetricName": "ucf_slc_rd_hit_ratio",
+        "MetricGroup": "UCF_SLC;l3",
+        "MetricExpr": "d_ratio(UCF_SLC_HIT_RD, max(UCF_SLC_ACCESS_RD, UCF_=
SLC_HIT_RD))",
+        "ScaleUnit": "100%",
+        "BriefDescription": "Hit ratio of inbound read requests to the SLC=
 (L3 cache).",
+        "PublicDescription": "Percentage of inbound read requests across a=
ll sources and destinations that hit in the SLC (L3 cache) or in a peer req=
uester cache.",
+        "Unit": "nvidia_ucf_pmu_"
+    },
+    {
+        "MetricName": "ucf_slc_rd_miss_ratio",
+        "MetricGroup": "UCF_SLC;l3",
+        "MetricExpr": "d_ratio(max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD) - UC=
F_SLC_HIT_RD, max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD))",
+        "ScaleUnit": "100%",
+        "BriefDescription": "Miss ratio of inbound read requests to the SL=
C (L3 cache).",
+        "PublicDescription": "Percentage of inbound read requests across a=
ll sources and destinations that miss in the SLC (L3 cache) and peer reques=
ter caches.",
+        "Unit": "nvidia_ucf_pmu_"
     }
 ]
--=20
2.56.1.987.g2ec0ab4260-goog


