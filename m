Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A058A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 13:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l/iodueK;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IqrRjzrP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nn0+Le5n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kIP7DEniR5Wjq9kCrROZzcsFI75UsQqtFu3RlMmPYew=; b=l/iodueKUHnXRE
	HIcdcsd1Mgyaw6ODr4Ol6e9wzSXS0iwDXStPJ8SGihLiUDiJ8nnzbkFMKlq17MqJ88HWbzmaiGB9f
	xm/Xel8CZo6lqGCjxRZcUgiI+n8u6wUx7zmFuPYe0O7msR5xDswqxVWxReCjmftoeOI3IfnY7+23e
	+T3bNtln/EFDi5g7Xoqq8iTm3KGXflJ/NO7f9xapVt5KRSLRVCPEt4qphpwbnOOpRW758WpLmyIBA
	En7Lw/+dQjyLdlRgvG0er3Ll5h1vQ9YsAHatzaFVa+NpvEO9Za4rUW8PCQ9Kj4mNOllLIsErdtRh4
	FkewhSZ+Nq7NpQoLPwEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHg7-0000000C7AF-0eLH;
	Wed, 09 Dec 2026 13:25:51 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHg5-0000000C78Q-1OKu
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 13:25:50 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASJZL2324501
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 13:25:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kIP7DEniR5W
	jq9kCrROZzcsFI75UsQqtFu3RlMmPYew=; b=IqrRjzrPHAoqggljv8EARyyaBoX
	J/sT0SebgHHrKJry+yRbbMuMOdux+dAUNbUfJon1JtUpzoKW0C1imjZOcB9DC50m
	gV5XJURFMzAbihG5YTTDaMHUV2IK8JxOEgchC5wwp0F+L/1HmSbYms1jPvJLPIo5
	QLhqX3ia+3M0Xt/ZpUVlD0e4mAwBryc6LXveP9C3StkT4mygKOCl2Khlvps1zlKl
	p0/Y6Tpjy3ybccv5WjA2EzHM4WMiGmtiJauecJ06X/p1PWZARECKZaN8rH+AqxJr
	FamFfhQ8bxSxMnnx48QOJaBj4ViLaeJhtSW3dzjL1KRtWTfqmioelnQDE2A==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amhf4f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 13:25:48 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921e1950a0dso17258206d6.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 05:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822748; x=1797427548; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kIP7DEniR5Wjq9kCrROZzcsFI75UsQqtFu3RlMmPYew=;
        b=Nn0+Le5nl1uahH7PZXk9Pk8jh5sz9BuyFzHwsvYIqsRC1/kj9cAMJ6W4rc15kL0Ddx
         d7u1lfVYCiW8KG9LEEu7QHjV5fOlmCXNVEqFppp5s91TSLLWO2NTbvkkNfoPYwG4an5N
         to5MvMbFrhScVix3SkINaI1EySi/RWbxWBZyoPXmV5ObxTPo8yF7bPSt36/tHjmJKvgo
         8aAGC3KOuA+wNi6RapH0mxxrxNizpltiR1jLe/qYXoafiCLF07sMv4bkl26rgj6bKsKf
         TwgaJ1PqntZMIHf2L6+9+brbO1w/h2HpkxBZOh2mPznbA41mfWhPbGSnoWHM/Oq+DWX1
         qedA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822748; x=1797427548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kIP7DEniR5Wjq9kCrROZzcsFI75UsQqtFu3RlMmPYew=;
        b=hHG67Jmcg4vUd57hdR8ZUbbG2ueYvE256926gcYazwf8uQvaxrfp4DO9MiEzgXZeSA
         Wp7lIefPDaFMLlz5juczTti1IYNPSf5jSlx5gbIOrxdpaRY26a+KaN+Li2IweC8gBH5q
         WW2gOXXPbpDw/d2GZkIM15jOd0pmDf8Vzfo/+jtyL++8Z43DwH1mZqjvx3FnxOBw6cun
         ApNg/yoKo2hvaC5lGToQ3v9ZeqLcJrqPeah4xCt0R3Xa2LX5rrL0mFkbAnPgVHUmycfr
         duNuAuWY0UUxnu3BucKDvRYRPeDN3/Edo2yqRgT48123aCLIEwwSGDThHjQuMYMbzSgO
         I3YA==
X-Forwarded-Encrypted: i=1; AL+hErFKR2rX5CAKspLWylKFjdPAYhyteLHK5qr5ZUOytzRCoF4maMk+dgQcrr//fbT6LuCAkXUURjvOjEoCalc+0EqK@lists.infradead.org
X-Gm-Message-State: APuU4Z/BI/ItY2bvt+bouCR3RCreC7C7/v6GCi5f1eYQou+ebVCk3i4Z
	8S0qxNDZOJI/KAm1Af1pml7owvgPY04jShdz8kfj1ZXJIBkfe7dHteSz1+YwmojxKuErs53XWqo
	VxhBsfw5e40ehEnIdagp3NbU/OXbyA8O7dzCvh+W4Ppq2p8fAMFkfcU8twJNd19bhulwNGDGvpM
	Miaw==
X-Gm-Gg: AZFdTZeCt744K2dzHP4kzl6qSFGUNfnH06mJKezljVKH1hkjJMX0LR+dZIq7evxkIb8
	esnPIcgVnKXtUrHoYuKHy1pam0t3ZA2mA2ESuZR4JQ7gdAT9IVsz1UrLzYmCSs16we/Yu01rNyT
	0Vy4pO2/SEx+IUiXFiwoI/faK8vqugkSf65c5cxmyepTKw2CTRFhiK4s7fowGkvJ7TKzhsiGSfo
	AiZMrD4ndqXJns7Z/L+5ayOaaHHiX+B+PV/YLNVFbc8QuFV96EwTXngs74MwPunfdZjckkPQQ3w
	tgovIbNzOF1bodeOd95OJM/VHYD6x7tsRcOsMiGahoojMQxLlh2n6eSlN9Lb27yGzMECyEYsTjf
	J6UYwhOXalh6B9sFadVScsmPioYN+JhF9R4OvN8rSn8miT0I8SiK0xoBcIuqeFjA+NQ4h1NYiNi
	JLCsM3Bmon0o6KYWFSFENg/PphXIs+pnY=
X-Received: by 2002:a05:622a:2597:b0:55b:d0f1:1dd3 with SMTP id d75a77b69052e-55e7daa5d5dmr31134061cf.76.1796822747551;
        Wed, 09 Dec 2026 05:25:47 -0800 (PST)
X-Received: by 2002:a05:622a:2597:b0:55b:d0f1:1dd3 with SMTP id d75a77b69052e-55e7daa5d5dmr31133611cf.76.1796822747004;
        Wed, 09 Dec 2026 05:25:47 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66630454sm678873a12.7.2026.12.09.05.25.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:25:46 -0800 (PST)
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
Subject: [PATCH 2/2] driver core: Fix use-after-free for devs in the deferred_sync list
Date: Wed,  9 Dec 2026 14:25:25 +0100
Message-ID: <20261209132530.168320-3-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
References: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: y0tXztylsAVAUIkrBTWsJiUq2z4W1Ztb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfXwzNt937uwj5B
 paTZXP19cyLygdOVYgon/8fXVD+0cZB6+seRlRbvrsALCodIm6WDFzsvU0X3EVpEcEGCpLJy94J
 8p8IdyeG3dlnGGhak0nflcukYzSLX12eqP7JLn7Bbe5iGY33OPzsUB0pLEAD3zm1+8XT2rfKlaM
 JZnbkLekB33YO1GYaHG2gbd0pW+GTKzhzEV6TSAumzpJlvg+pSjn9abqn8Ksfm/OSvm1JJ+gUdW
 t/ld1YtNroKHl6qfmgUJ671mYU9EOYSC+s8ntZkKeEn3Lta6UgNCFgtZYNCl61EnOU6fWrhUFV0
 2atF2zt728MzrV53kLw7JZp4j44t6pF+cnf3pSuoJRF8YumQzh7Me+unGfRCcHyvZRV+SQPyfk4
 gp1pYMwEAM8B3I+axX7DnRBfzITpVwz02Oe+qrhsj+v5uCmy9CawWuX8K1FS8m+ezz4tkzr5TM5
 FLa16tVh7T2/7eLztqA==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b1956dc cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=NmvYfOb7eQr4MIvXuioA:9 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: y0tXztylsAVAUIkrBTWsJiUq2z4W1Ztb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX+YqQ5tr4ok/7
 VDgBapdu3bUcF1zt0WrrhPnTVwyUG/OPWtEUOX0nfG4gPwRRqj5FhkBoTlej1mkQ2OfpEuT6oZp
 wjS5B8yg9x0EgzxleWuf6BjHwmrqEpQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_052549_378828_87AE3D80 
X-CRM114-Status: GOOD (  21.41  )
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

When sync_state is temporarily paused, a supplier device may be put on the
deferred_sync list to be handled later on when sync_state is resumed.
Before that happens the device could be removed and released, which would
leave a dangling pointer on the list and lead to a use-after-free.

Fix this by removing the device from the deferred_sync list in
device_links_purge(), which is before the device can be released.

Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
Cc: stable@vger.kernel.org
Suggested-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---
 drivers/base/core.c | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index ff64fa20b693..b8ab198accba 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -1304,6 +1304,18 @@ static void __device_links_supplier_defer_sync(struct device *sup)
 		list_add_tail(&sup->links.defer_sync, &deferred_sync);
 }
 
+static void device_links_remove_deferred_sync(struct device *dev)
+{
+	struct device *pos;
+
+	list_for_each_entry(pos, &deferred_sync, links.defer_sync) {
+		if (pos == dev) {
+			list_del_init(&dev->links.defer_sync);
+			break;
+		}
+	}
+}
+
 static void device_link_drop_managed(struct device_link *link)
 {
 	link->flags &= ~DL_FLAG_MANAGED;
@@ -1565,7 +1577,6 @@ void device_links_no_driver(struct device *dev)
 void device_links_driver_cleanup(struct device *dev)
 {
 	struct device_link *link, *ln;
-	struct device *pos;
 
 	device_links_write_lock();
 
@@ -1588,17 +1599,7 @@ void device_links_driver_cleanup(struct device *dev)
 		WRITE_ONCE(link->status, DL_STATE_DORMANT);
 	}
 
-	/*
-	 * If the device is on a transient sync_list leave it there to be
-	 * processed later on, but delete it from the deferred_sync list.
-	 */
-	list_for_each_entry(pos, &deferred_sync, links.defer_sync) {
-		if (pos == dev) {
-			list_del_init(&dev->links.defer_sync);
-			break;
-		}
-	}
-
+	device_links_remove_deferred_sync(dev);
 	__device_links_no_driver(dev);
 
 	device_links_write_unlock();
@@ -1714,6 +1715,8 @@ static void device_links_purge(struct device *dev)
 	 */
 	device_links_write_lock();
 
+	device_links_remove_deferred_sync(dev);
+
 	list_for_each_entry_safe_reverse(link, ln, &dev->links.suppliers, c_node) {
 		WARN_ON(link->status == DL_STATE_ACTIVE);
 		__device_link_del(&link->kref);
-- 
2.43.0


