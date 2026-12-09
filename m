Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10AE1606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 13:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HniyXnSE;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h4Mp5HZH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GUMyhSgZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=caFirnzwvm0UkA6+Ai4psd4Ptok9oeMfTTMA7ZcFy8I=; b=HniyXnSEnUQfJG
	gxAkYfZpBAPsgCpfF8xavGF9pPz9T8eCUcUbCTUSARXVjtOTyvVxFHTrFuFklNyD8Iafp6NuAgA1y
	fW9/jxTHQS65B0Qj4iIA0JI1mBL/vSiW1vU5Mt0OgtheCjna5YglfDovpwt0Nw4O6Zk9EA1C1sKDi
	8XwIZRWvUjG0+nLU3KDjFYXlrLBhgR+E480yGYc/9mz+ofeSyVXIzRfhJHMXTv0dMGmCu2b+YG7Rl
	uwR5eHUmJ+xGsW4iPbk3S4JC5we3igdGiBTDWJlsCaq4K7ndtNY4p9vzznq08FpGNuHmTkBordxgP
	cE4oPbF+BDwIz7LrV/EQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHg7-0000000C79r-0D90;
	Wed, 09 Dec 2026 13:25:51 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHg2-0000000C77Y-1Je5
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 13:25:47 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ATKTq2236128
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 13:25:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=caFirnzwvm0
	UkA6+Ai4psd4Ptok9oeMfTTMA7ZcFy8I=; b=h4Mp5HZH9YpTxez3bVz4AT6OUkX
	N6O1ZhbxxH58oztRZSvw2MPTAq9GVkbXqZ0532R+y5R7t3H8sZk4WrxPci4DEyKq
	svVwCEzk0ZX1WRqxYf7R15KgNR08Qi24z5gKEYodZBYFeo5HOfPqwN3yol0g80sF
	29jSjm6t6vhWvlMj8P7G0980xZjUWAt1usC1kfdeuRaKqMihonpNJTRjBbNnm0jo
	swYQOb/CAdQt0Uz5U4+epaao1XPlPbaDqfRfj6MDMOBjrwSZyn9oKOq2ktQbc1f7
	XVjZtwNThASQufGAzU3b3ShYqg2ptCIlO/NLomwCfcS99VLzjsJd/+z4HmQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjcs5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 13:25:45 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d53d0bd3dso14770751cf.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 05:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822744; x=1797427544; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=caFirnzwvm0UkA6+Ai4psd4Ptok9oeMfTTMA7ZcFy8I=;
        b=GUMyhSgZYWKBMXtj4Y/K6gqol4hUvurj1e4kPF2JZoilmsRuqDuLgppunx5jTQv8yz
         qnq4DqoOfLtYjVIrBuWPghMgXn5xFnEh71CPkOhQDO/vOoN5QjEa77511ox3RLJ+4DoZ
         e+THNF4PhQZZ0wb19BGi9pMRqAjjpquEiljLGc2jwIh2uW6Fkv3AEeFHJu2H5jLlQiQa
         1GJQ+GGa++IAk27I14LKWcNTe/OLIGIcIBvOGj4EivHn+/0OcoKfhGm01h1ZqNUuMD4v
         kCoAHiFn5JIL5/BGPUeodOt9TwlP3GCGsjo3Cjwzz7hnAAAHqoldW1wWTyJ2n31PPVXU
         CVow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822744; x=1797427544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=caFirnzwvm0UkA6+Ai4psd4Ptok9oeMfTTMA7ZcFy8I=;
        b=tK2ioZQ1+1R1VT6Yt8jOXzDDEZWsMEatRBqsZht8sVaZTM0iaZ7iOTqOYRenPXAx9r
         dNjCl/Etlb+uxLxMrozChCpJnn6/bOv1ebc1DOfRe6qLLCrTQecRaxMPNLx+57yoXF/v
         50GbjkC2wVswgOoWcBqxHaxmkj6AU9WnALHqou9w6dUzOo6orhdOTLZl1BjpGG+cbKup
         KQIESpQn0yKWA9H32xaoojYBZqBCZSupHXb65BCI96fKyoR5jaf4n3I5co2lzE45oaa8
         oqcFLkxADzoitu3oM0VKh7fZ3/34Er0+7pbq9DDVrcMK1lsK7HhwM5Bi2EFw4jB9IQt3
         WZUg==
X-Forwarded-Encrypted: i=1; AL+hErGhhoawhYj1Ita4l/coZKJiPJvcp4HL734n2zv4jy+kXZ1j37WNHeT6LphTZeov9FbmPEeuh2tMh5Syk2jl3zAm@lists.infradead.org
X-Gm-Message-State: APuU4Z+lVH3sKUeV/MRk0pyNed0ZnwUspEs2z+e0YEfQdKu0ynSfiuEe
	99zMorXQC9wMB9x/frUWQDOmjSOoSnoFGRRgg/ozzMPg5uotOk/B2J8PRgDfWs69CdN4zeHFv7s
	j4IpLkF2GB5HDNSAmJSGxzPrmQKxugfr1YxWpYBltEk8bIDNTyqLCsnKbFaIq89P0Fyh+PQugin
	bEcQ==
X-Gm-Gg: AZFdTZfeYPtDxU39hdj/zV9PJSTZmcX4fYXAMbCuLbcOI75fNgkFtU9of0XNGqov0gd
	T3hp3c7f1z/Gm8NIIgyJun5fiCOJu874cG97tmbyWgcFHJYjNTqvpWKTTzfrWHzzWooYMUVshPq
	GO8US4UfVQX+1QVTrruS+42+mc2WsGVMRQQwGRCBFj0emGQid9xlGf/08zP0y+kjRMeyrIX1I5m
	q8sX9zbcoK+PaY4sp6VsphHJ5h9n6fdllD/WJEmNe94nzhL1JHZ78eUmDw3L05Qo4ZH1QQfKWJv
	YadrIMlDtCKvgkwEG6cRIm3/m6+ZMBEr9gtl4orvKWxIKd6AMRtNPzHDkkIv6udksbZDh6Gkn+z
	hYZNZNkM/jymTfksgNwTiLlUNyB+w9r08fSY/LJl5wcQPtTJv+TvbSxeE4Ubiil5iSxEAFlluBv
	t6GaCO+ghStqj9zWjhdro+AAPm5z2NBwk=
X-Received: by 2002:ac8:5e12:0:b0:536:54b3:157 with SMTP id d75a77b69052e-55e67b61967mr89799911cf.26.1796822744482;
        Wed, 09 Dec 2026 05:25:44 -0800 (PST)
X-Received: by 2002:ac8:5e12:0:b0:536:54b3:157 with SMTP id d75a77b69052e-55e67b61967mr89799481cf.26.1796822743851;
        Wed, 09 Dec 2026 05:25:43 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66630454sm678873a12.7.2026.12.09.05.25.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:25:42 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Geert Uytterhoeven <geert@kernel.org>, Brian Masney <bmasney@redhat.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: [PATCH 1/2] driver core: Fix race between sync_list flush and driver cleanup
Date: Wed,  9 Dec 2026 14:25:24 +0100
Message-ID: <20261209132530.168320-2-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
References: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: Iqj2KZlbGhAAXmlzI5x8CXK20lKMcmI0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX/l7WZheHtfER
 W3ZKsSjdIZ5hRPd5z2SGldh8AzHkNKj3HJh/zsl+Uzjcyr6t/lHnVdCzR/Y0hwOmsNklf3wl+iy
 nQWioKh9meLML2rIhgfSMVFX9oJfDh4=
X-Proofpoint-GUID: Iqj2KZlbGhAAXmlzI5x8CXK20lKMcmI0
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b1956d9 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=a0YK67629HgDkHqZEj8A:9 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX++nSVJWoS5X3
 TliP7HhgtIeM9as/sQVHfSyeURa3eRIYXzpiOc4+70QdjUyQCnaQ9ncHVQyl7Ap3hwP8i56mssu
 z985YHjgmtyBWMRCcqTMf6LWZn1q7Lx5Udx3lKMek9J1lEbQ7f9AfB5GymxiQCFOWy5kvKyGIiw
 0q7NcvkRoUCGv1V/4mDr6/X/EziBGz5WL1WM3kjFODs9ubt30sNYvhyFlbC6uMTGV3fQW5f+Z0s
 0nGpJFDVtZpyxMnWIpuP552Mxvszi6tmpQPcmPEqrH6WEC6g3wTQL2yBVUcEWetCN6jkccwMJaw
 1qqlSzQMru2FcMdt6KSuHjP781f82JV+arct/O+8yNgp1hot/hclvDv4p23ewHVtFnlrJGWubAy
 ItO0nSn41kVwQxBzaiiGt/CFJZdi1/VUpX047p9cUwFFPlKL5cn4yGvaeZQzmiP7ARTn/LGqCLn
 unEn/N0o4UqtWdV7aVA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_052546_494312_C373DBE9 
X-CRM114-Status: GOOD (  21.31  )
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

The device_links_flush_sync_list() operates on the transient sync_list and
without holding the device_links_lock. In parallel, it's perfectly possible
that device_links_driver_cleanup() unlinks a device from the transient
sync_list, while the flusher may be iterating over it, because the
dev->links.defer_sync node is being used for both the deferred_sync list
and the transient sync_list.

In this scenario, the flusher would typically fail to drop the reference to
the device that was bumped earlier by __device_links_queue_sync_state().
More importantly, if the unlinked device happens to be the entry that the
flusher has already cached as the next one, the transient list would become
corrupted, leading to even worse problems.

Let's fix this by removing a device only if it's on the deferred_sync list
in device_links_driver_cleanup().

Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
Cc: stable@vger.kernel.org
Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---
 drivers/base/core.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 44f79f427b6b..ff64fa20b693 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -1565,6 +1565,7 @@ void device_links_no_driver(struct device *dev)
 void device_links_driver_cleanup(struct device *dev)
 {
 	struct device_link *link, *ln;
+	struct device *pos;
 
 	device_links_write_lock();
 
@@ -1587,7 +1588,17 @@ void device_links_driver_cleanup(struct device *dev)
 		WRITE_ONCE(link->status, DL_STATE_DORMANT);
 	}
 
-	list_del_init(&dev->links.defer_sync);
+	/*
+	 * If the device is on a transient sync_list leave it there to be
+	 * processed later on, but delete it from the deferred_sync list.
+	 */
+	list_for_each_entry(pos, &deferred_sync, links.defer_sync) {
+		if (pos == dev) {
+			list_del_init(&dev->links.defer_sync);
+			break;
+		}
+	}
+
 	__device_links_no_driver(dev);
 
 	device_links_write_unlock();
-- 
2.43.0


