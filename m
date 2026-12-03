Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9EEF606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 16:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jqne+nE9;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LL3/757W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=In6x7z12
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hH751GR0NbvjCF1JTjrhvZTtDEQIH8fzMmKU6/5SREU=; b=Jqne+nE9O+PdgXVXP+OXcNmDbW
	T0s0aJge0a4/jcF6sj/w8xqtTqGW4BkwAREv3IV1qu084kuWN2AtoOYR0XMtgdu9x1DCVAUHBRXys
	+UZqdPECtf1iiyE01ACO4rc8pNJ+80Dys7daYwqXhHwWUJJcAEenxrCp4mSZX/aJNe2ltN5uPQuBb
	FFT3WypOHpINgL0UM+xM9+XSsROILceWzkIONlw8Y1k7/we8WSbWlNmwf+WyUp7QNutE+htf9CFoU
	kUjgYYSAMGYS8kg95x+kdVpyyX/XI6PZDhMf6URotbA4hOu3k2PsXA23A+nY9A2c+R3U2t+L7fVcI
	gAoHLd7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZA27-0000000FKj6-3PpR;
	Thu, 03 Dec 2026 16:51:47 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZA25-0000000FKiP-48Yo
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 16:51:47 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmJCS3444738
	for <linux-arm-kernel@lists.infradead.org>; Thu, 3 Dec 2026 16:51:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=hH751GR0NbvjCF1JTjrhvZTtDEQIH8fzMmK
	U6/5SREU=; b=LL3/757WpYep0mrX6l2MBIdKNh5QZDLPOJ+F+Cczv/psmE9MFyy
	C17SjlsfyA+RrE150ISVc7UtMFzDhgFCSW7Xi0CVVoh+r2Pn2GkorLvNnHOi6Yjm
	pdPlV2YpgGssCBPZ8A1y9XqUbh/xLGQ8N26ZwBC/8cS6e8MDNtbyAVamreVYPi2N
	RNuQXhIFYlzkbmtWrv4ZhuvR4b31kPpA+r5ODq3vOR+ebmXXdOOfeYAD7iLO5ocO
	kQTBuZ5jGeszsVJVICgs7Fno4a5HWGV7hO9gwzRK16cjq3fD17WWa1EYLCgH2fh8
	JChJtUbKv6gkzPfQkMfp5E/HM/TuoaFH7HQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28gaw8g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 16:51:43 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a7d3639f5so30639085a.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 08:51:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316703; x=1796921503; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hH751GR0NbvjCF1JTjrhvZTtDEQIH8fzMmKU6/5SREU=;
        b=In6x7z12kNqBGZs4hMQx8K3lWcWT+BbpGsXvmNumIFCSkYRWsoxUqhN5N03SYQMN2Z
         HTKyUl7j3h2DSu1ukRTS/2jGVxv2GnYXIOlyhSHtA3HOOxNh2nANdF0e4jMJrrCdcCcg
         PN13azXZv1uI0lIqH5KxqrczAK/3yquOgBCV4X0pBEvxX6BmkclopzzLznQwhl3JjSmL
         TMBpK51AVU4pHzhaXDSs4Ji3TcWZEpwraSz7BPOUzh9qlptw1dXCP5b4Viio1Px7+BRo
         hDNI/8FqroviDeFLu5xpTJ5YG7Vtoj/OxrjvfjZrzkdJoh3LJrm1HvMyReh0FVYBWMsK
         7eGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316703; x=1796921503;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hH751GR0NbvjCF1JTjrhvZTtDEQIH8fzMmKU6/5SREU=;
        b=iBgGwSVrikjNHQjHg92PBrIzCheYS/fW2m/wVFGQ78L0OltVC54VqGq6+cM4jwIDk4
         XlFK7fK2nwBaFty0Xaj9k/jCerdQzGfotHOLVbld4E2O6uC1i9XoD8WhzK3jqsAPe5EG
         J5kzCpakg67e0La5rY+tc7IRgNORQnBYR39hUBi5yNGKAFPfZipBgBlNZCWbCWwehGIz
         qgDy50yBa3xWd5JjXCBCOraG0Ixd89bYJRbT0gu/Ppyy5TIUxpSkx8PY56ZEk13eqxsE
         6flPQAxN3+I0qABIMEAE5TyZ8hJFsnVIXQB4qvZnpyucVT5YWkA6q2QnXh6ZnSOgMJun
         onMw==
X-Forwarded-Encrypted: i=1; AL+hErF+EzFi9P555b7BlhnZKXZwZRauPSPaqkL+KBLUW07Qe5WubvFQupSmpSb9oMgJz/pYZs7ItaKDFNhdMW61LCqm@lists.infradead.org
X-Gm-Message-State: APuU4Z/k9iU8rxnhZIJtgVIkBC37ZulmOr65eEAkaXnjUxXMlAFywvw0
	NA2kzqNrnvhAGWYQMrBynZi7izNnMGsNpBGGfH8xJWFIjsswkd8PPK+8z+d+lyqGI+qGoHbUuVU
	/gIA7nh+fpFGVSNj2i74cnmacwlO8j24dFgMZaI3ULPsP37Qz3A8cGa80AkNGwZZBn5ZtpV+NjQ
	/8ng==
X-Gm-Gg: AZFdTZdkuBWBxn2QWTYSkhDFIQIBp8zrsIs9dxzff5/iic9+PE+qNxVqSWswbvdEEDz
	EqsQwf/EJzXVIh5KP40QPZtnxcq2I52nPQx3AleY8kjGJg1HdjCPiBQQkiMaxoBLim2Awue5gCe
	nGNfAvWxYYgkjVaSqqf8tPMK/Qx79qox5sgzVW8eIQJN00m/j2DYgShMoeOc28B6kget/M+lIQa
	RdAFneqEf4HOr9ZKCeGbHRgpU/4gguHf75ANOcbbbGsu6PgR4056kFGopWkv1ThoaRMbAkpSd/+
	fQf7Z5F4BJaXTbcatR3ZiImSBDMdMlUg/zBOyu36d1snJzs7oCKU+HKCXLfbecB+X/FAo+LZMT2
	ABkfAM8Hro/7/zEDQLgy5YyBWRkEuCD48T0wRTZMTXxHCpgKg+lOU6oITdJkxGQ24dlNQqEm/hc
	SsAoYO/SI76yiFFOPII/XlREMJAfOsPLg=
X-Received: by 2002:a05:620a:4551:b0:949:7270:a7fd with SMTP id af79cd13be357-949ba99424amr8005481285a.32.1796316702664;
        Thu, 03 Dec 2026 08:51:42 -0800 (PST)
X-Received: by 2002:a05:620a:4551:b0:949:7270:a7fd with SMTP id af79cd13be357-949ba99424amr8005476285a.32.1796316702142;
        Thu, 03 Dec 2026 08:51:42 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3804eesm2994066b.13.2026.12.03.08.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:51:41 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: [PATCH v2] driver core: Fix potential use-after-free for devs in deferred_sync list
Date: Thu,  3 Dec 2026 17:51:32 +0100
Message-ID: <20261203165132.455351-1-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 1BZQwQFBZwkLBZMJbxY84J2Hm6L9Pevf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX8z8Uvpsn1jlw
 bMnFhGIOcIify3MTQOVNS+KE34eWWQnietr3PrHIKB8Wq+V0KqI/Bmc4FzNEImB5wdEfPDNCAnY
 KDxJAomfmEjZYTC8gkZPPXRUpx3x1VP9mQH1S+jJ8lW3NJA/6AyGd7fYdkiujMpUeF2SThhdu+f
 lqljlQ67DCINhPpg0oOrX3bYvc5OGR6CNUF4m9njbtGfB14vgneX1EG8/2p8hZ2TyJW5kuNSJjx
 MMkGEkjUD1N5MboX4ANNrvsRa7hc2PxVhTqALMGb6oWEUwEBzkcKmPbF+JjMarpNpIq+qOHXmOk
 IAqtXhcE1Evtp89TaN9uEei9VIIIljFyB41KL0KY55xKpB+F8xHr48UQE0rAsuzmJ7uxwG6WSd6
 sia8ytwNJ2aiCu2snRTQlh7W2yeZ47Hh3uKVxfVLzp92PoLUZXjPUBVr0Ma+ftToBB9T+CTP5Q5
 QMTKXg75YieLaHzZEmQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX9mvIpARpJ9D3
 LB4MHCp/4pbw4gK1C8+RjuXfCCZABGy8PSVq7+tFoM3MejVgnnlSDzVtuk9Z+7+6iLMzAqPwRY2
 HSSJyB/Xq/ze3cPxV7drMOIqXmOljl4=
X-Proofpoint-GUID: 1BZQwQFBZwkLBZMJbxY84J2Hm6L9Pevf
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b119e1f cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=inQTvom55eQ5NzjN4NoA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030067
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_085146_093974_340066C8 
X-CRM114-Status: GOOD (  25.81  )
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

In case sync_state has been temporarily paused, a supplier device may be put
on the deferred_sync list to be handled when sync_state is resumed. The
device could be removed before that happens, which would lead to a
use-after-free.

Fix this by holding a reference to the device while it's on deferred_sync
list. Let's drop the reference when it's removed from the list in
device_links_supplier_sync_state_resume() or from
device_links_driver_cleanup().

Now as dev->links.defer_sync is shared between deferred_sync and the
transient lists used to call sync_state, the two cases can't easily be
distinguished when deciding who owns the reference for the device. Let's
therefore add a separate list node, links.sync_list, for the transient
lists, so each node and its reference have a single owner.

Note that, the put_device() calls are done outside device_links_lock to
prevent a potential deadlock, in case it triggers the release path to run
for the device.

Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
Cc: stable@vger.kernel.org
Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---

Changes in v2:
	- Move the calls to put_device() outside of device_links_lock. Sashiko.

---
 drivers/base/core.c    | 44 ++++++++++++++++++++++++++++--------------
 include/linux/device.h |  2 ++
 2 files changed, 31 insertions(+), 15 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 44f79f427b6b..1c394714d6b1 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -1219,11 +1219,11 @@ static void __device_links_queue_sync_state(struct device *dev,
 	 */
 	dev_set_state_synced(dev);
 
-	if (WARN_ON(!list_empty(&dev->links.defer_sync)))
+	if (WARN_ON(!list_empty(&dev->links.sync_list)))
 		return;
 
 	get_device(dev);
-	list_add_tail(&dev->links.defer_sync, list);
+	list_add_tail(&dev->links.sync_list, list);
 }
 
 /**
@@ -1241,8 +1241,8 @@ static void device_links_flush_sync_list(struct list_head *list,
 {
 	struct device *dev, *tmp;
 
-	list_for_each_entry_safe(dev, tmp, list, links.defer_sync) {
-		list_del_init(&dev->links.defer_sync);
+	list_for_each_entry_safe(dev, tmp, list, links.sync_list) {
+		list_del_init(&dev->links.sync_list);
 
 		if (dev != dont_lock_dev)
 			device_lock(dev);
@@ -1265,7 +1265,7 @@ void device_links_supplier_sync_state_pause(void)
 
 void device_links_supplier_sync_state_resume(void)
 {
-	struct device *dev, *tmp;
+	struct device *dev;
 	LIST_HEAD(sync_list);
 
 	device_links_write_lock();
@@ -1274,16 +1274,20 @@ void device_links_supplier_sync_state_resume(void)
 		goto out;
 	}
 	defer_sync_state_count--;
-	if (defer_sync_state_count)
-		goto out;
 
-	list_for_each_entry_safe(dev, tmp, &deferred_sync, links.defer_sync) {
-		/*
-		 * Delete from deferred_sync list before queuing it to
-		 * sync_list because defer_sync is used for both lists.
-		 */
+	 /* Stop if sync_state got paused while unlocked. */
+	while (!defer_sync_state_count) {
+		dev = list_first_entry_or_null(&deferred_sync, struct device,
+					       links.defer_sync);
+		if (!dev)
+			break;
+
 		list_del_init(&dev->links.defer_sync);
 		__device_links_queue_sync_state(dev, &sync_list);
+
+		device_links_write_unlock();
+		put_device(dev);
+		device_links_write_lock();
 	}
 out:
 	device_links_write_unlock();
@@ -1300,8 +1304,10 @@ late_initcall(sync_state_resume_initcall);
 
 static void __device_links_supplier_defer_sync(struct device *sup)
 {
-	if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(sup))
+	if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(sup)) {
+		get_device(sup);
 		list_add_tail(&sup->links.defer_sync, &deferred_sync);
+	}
 }
 
 static void device_link_drop_managed(struct device_link *link)
@@ -1565,6 +1571,7 @@ void device_links_no_driver(struct device *dev)
 void device_links_driver_cleanup(struct device *dev)
 {
 	struct device_link *link, *ln;
+	bool put = false;
 
 	device_links_write_lock();
 
@@ -1587,10 +1594,16 @@ void device_links_driver_cleanup(struct device *dev)
 		WRITE_ONCE(link->status, DL_STATE_DORMANT);
 	}
 
-	list_del_init(&dev->links.defer_sync);
+	if (!list_empty(&dev->links.defer_sync)) {
+		list_del_init(&dev->links.defer_sync);
+		put = true;
+	}
 	__device_links_no_driver(dev);
 
 	device_links_write_unlock();
+
+	if (put)
+		put_device(dev);
 }
 
 /**
@@ -1867,7 +1880,7 @@ static int fw_devlink_dev_sync_state(struct device *dev, void *data)
 	dev_warn(sup, "Timed out. Forcing sync_state()\n");
 	dev_set_state_synced(sup);
 	get_device(sup);
-	list_add_tail(&sup->links.defer_sync, data);
+	list_add_tail(&sup->links.sync_list, data);
 
 	return 0;
 }
@@ -3249,6 +3262,7 @@ void device_initialize(struct device *dev)
 	INIT_LIST_HEAD(&dev->links.consumers);
 	INIT_LIST_HEAD(&dev->links.suppliers);
 	INIT_LIST_HEAD(&dev->links.defer_sync);
+	INIT_LIST_HEAD(&dev->links.sync_list);
 	dev->links.status = DL_DEV_NO_DRIVER;
 	dev_assign_dma_coherent(dev, dma_default_coherent);
 	swiotlb_dev_init(dev);
diff --git a/include/linux/device.h b/include/linux/device.h
index 6b082c638d45..ba6879502b60 100644
--- a/include/linux/device.h
+++ b/include/linux/device.h
@@ -485,12 +485,14 @@ enum device_removable {
  * @suppliers: List of links to supplier devices.
  * @consumers: List of links to consumer devices.
  * @defer_sync: Hook to global list of devices that have deferred sync_state.
+ * @sync_list: Hook to a transient list of devices queued for sync_state.
  * @status: Driver status information.
  */
 struct dev_links_info {
 	struct list_head suppliers;
 	struct list_head consumers;
 	struct list_head defer_sync;
+	struct list_head sync_list;
 	enum dl_dev_state status;
 };
 
-- 
2.43.0


