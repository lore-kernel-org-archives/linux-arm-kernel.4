Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA904606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 11:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S0z1O+Id;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H2z8jmFt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iqDbMN4c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TL50zZn50Md1YY/0aLT3lyUTuP6ZW1im4G2vaxqFhhI=; b=S0z1O+Idm85YrbQ3lGkW8ZAiUd
	b2e1Y4pwj45JyfJZ+ga3NnuP9IBRzAjUSrFYFWZjmklI/d9WCe74ADbqg+489X0VDLRpvN0lEnOWi
	v+JQr2XucrzwYPNw3Z7cuOvFdlcGh9hu82q39a2YaVobEeSuCVTLnlnrU2r1qVuaUc5Cdvektj3Yg
	j6MeJ7dCiphmp7v6vB55j9XznNifW2IZSCZo+6p8gLD7zM+BQWDIEr1WOkBUpyvxu0fUnrxwSTrPZ
	/T4c+HxNKr6bk7LiuI0B3NfM2HaPQwd+SBiiwNSY3ajZp++7HayAFwDkf48CQhPle+W0Jwikv4AxR
	0W0hqhSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5LI-0000000ERRw-2H84;
	Thu, 03 Dec 2026 11:51:16 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5LA-0000000ERPS-43hM
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 11:51:14 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGepU2692464
	for <linux-arm-kernel@lists.infradead.org>; Thu, 3 Dec 2026 11:51:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=TL50zZn50Md1YY/0aLT3lyUTuP6ZW1im4G2
	vaxqFhhI=; b=H2z8jmFtEpFlspx+wA1K/qqfbE+RwI7yCXkQd42lGj6ow3i0TG2
	TqPsMQhwoMm12kGtIYCmumcqblP3eVIUAmMGaRaFFf4f+5fAIT7uXISkoph7bC8g
	xyXip6yZ89Uu6obLCcsbPCPUUQ1UfCQTyQsFfL9nCIKHwP1KIYfIzAdMpJFBBLYB
	RzABWWcH51tIpsSQAa8otT4EUPHWILpYMLC4l7xd+lMyavwFhYC5G/h3RlBiF5CR
	P4qgYcL6aZ9Y1PUHODVDqyzWqs4vgUC0jo04H+5mtnNV6TWFYF3QKef46dFwGsiD
	Qe8IM45so07plEKEQ6crlPIe7igHST719pA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28g9mmr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 11:51:08 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a75bc3bf3so73881785a.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 03:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796298667; x=1796903467; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TL50zZn50Md1YY/0aLT3lyUTuP6ZW1im4G2vaxqFhhI=;
        b=iqDbMN4cwiSfUdpj7RHgrGMV05SL8U6v7HeXFWksHRcR6bYaDHOebNS4c45vKDGPtg
         eGCwTivV3MyS5Y2WWXliZu/tKrJmcRGFMeJVi2ASxxPaX5M21ou9S7ZJC0MSlxauv7a5
         6qP+oiMtLiT6AWON6BAVShS2eLbgoccNVea4CCI7oHcdwB+O3Rd8nZMLJjqAMvFjdoLG
         3WigH04sD1+KOXsHS9xD3fYnZg7X+YGrUu8TCsMpxUkJ5kIFWbiVTRq9OkjmLRFwc7LJ
         i7Z0AZ8whuMG75SJ0D53gOc/Z4/stYK698jIFFkuOhjy4PGG51Yn5xJA2IZvHA9Erysk
         P1uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298667; x=1796903467;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TL50zZn50Md1YY/0aLT3lyUTuP6ZW1im4G2vaxqFhhI=;
        b=vBX8MSGWFLZZWIn7268NDxPK1LmtxD/njI0YaLTwgR6w/F7YROlkk3tL03HNSUO1BZ
         Qz0UvxJBPA2WSOygl6KjLJz83IADY3zzupAqR7TInqblQAJw+HjAVNsK8ytiEV+W8bVe
         HXA7uwxmCJ1tsHs8ycqx2YPPPCBcbNYfNvzBfxCFsW9Z3h4U0il1pruAaD9XZkGdK/OQ
         CHeGxO6aPcaQiJl2qq9sPNZDGVXMOdJBk9jTbK2SBuyKFBshzjFUJzGOVknfe4WoWEP8
         RE7vrHzw888zQyGVblVprtNX+1kXXgHv3TLPVKgT3so/gAlT9aE7s44FPrXjRe3tHVAy
         D5yw==
X-Forwarded-Encrypted: i=1; AL+hErEldXmQSvHROOrssWJ4U8Z2pjO7wql7i1v6dDMThz2fle1fuQfzvqYLmjnahR39ExkI8wzcwVjHNGhCYTzJU857@lists.infradead.org
X-Gm-Message-State: APuU4Z8QbWT4VVb9B0whatFMFgf7LdXsXZPm1XtSMTRURc21X1o3Iqwr
	WR162okRxzNa9llPRTa2+UOCS69qvRq+fBxEU7/JfLCJQuNptm0gd4dYer9kMQ1v1iCnirop+fB
	BDDgvz006vxj6214Dywlajo8ZYFSh+ohtes3B4AX1f5lpLRKyiDO7qzF2ZjwbNa6QzLoTcrM6ut
	EcBw==
X-Gm-Gg: AZFdTZcx+UCT3eTzO3VM59fB4aGpgYw0aJD6XF922FsLv8m0HD/r+vsWGvKpV8ymsz/
	+kQX1yxIb9rG4OPUcnqnjtQgwO6mlRCuknAcMAKOEkADENF+7GSi5VuHauz5aipgNXQ+7Qu59iy
	Ujs6yA8HLj9vj+ddT4L3AplgKVqVcHF+wlrmRiIZ7mdYZPbxMP2sylBUbav3+9rTaXn+96M2y6j
	3raL/GkrDIiWu443FbckQIHAdWDNNwq5VoJUlfaNGOY+UNjIXQ61MAb0RL6aBq031iUeFf3ZAGi
	D1BDVBeXGnOcjfYzhIqt4AEZ8vhrzuCS3bJs02FSZJp00L6RQ3a1WEex1XbHmI+nnySxTQdQDpp
	1FZvzTzc8XndKW6p1LQJJptoXk//jJoOUlSA3gJZrr7H1Tjg44TLX3cNe7O+gi2rAKH+cfmGXfA
	D7qfq+pD3L3QMhYI1X4DFQLXdHnxnVue0=
X-Received: by 2002:a05:620a:258b:b0:93f:633b:ee13 with SMTP id af79cd13be357-949ba965a39mr7831823885a.28.1796298667225;
        Thu, 03 Dec 2026 03:51:07 -0800 (PST)
X-Received: by 2002:a05:620a:258b:b0:93f:633b:ee13 with SMTP id af79cd13be357-949ba965a39mr7831819585a.28.1796298666654;
        Thu, 03 Dec 2026 03:51:06 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1447341366b.11.2026.12.03.03.51.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:51:05 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: [PATCH] driver core: Fix potential use-after-free for devs in deferred_sync list
Date: Thu,  3 Dec 2026 12:50:53 +0100
Message-ID: <20261203115053.300760-1-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: G7Tn8Cv75Nu3NhSE4EhWVxxGGpEDgiCL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfXwTySN82/Oc89
 hXIN4eXhGtVzuGyj5H8BbKpKfdxcDdINxDeonUwI+FEJ3Myb/KLqsPubhYUyVzJazkOSHv0nLuJ
 XPQqpCK8/Tm/YynWJzhwdp6lSb1qUCZwlDKDdd+38kgueYSAGNiSHdCGcimyaY8XPplay3/lMhe
 VkQc8rFSy6Eqm/2NBcqVDGjXg2KiENmW/CXc8vi3I87A8EDaGLVZ2XNMlfuo+cqHUgkfnwApHAn
 LpOe8e+QIiyaoZmghQK2SlRKxLQ+oboqJoWTUEZdsUwBhRB6JrtzAnHxCklBFLnJfxBwUQPRwvm
 mBJy1WyV3eZSmPaI+21CPOIiOA6qH1kW89fUVqHbL2zGrYBNB2OC4N1fiDEZ6DG7vGJCqr91nwV
 0DNjpL8wDAWI6EybTYNvXg1ArOB8m5L4sbiWNEvM/jwiFJxV2hI/Y+ZNYVwOOUk6kwuY7SwxedP
 9lB6EpetgiuETV/td7A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfXyovdExVD0fmu
 fbZZwnxI9I0hxeqJ61oFXsHZdkORLLx6g1IvErf+SKw1Ox/FXyj3JjgUZ1aB56KVxpO6vvZnMcv
 Pv6QSwyCLydI9qTJbGgmitR8HjR+6GY=
X-Proofpoint-GUID: G7Tn8Cv75Nu3NhSE4EhWVxxGGpEDgiCL
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b1157ac cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=suWpT-ggreXudhtGGVgA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030047
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_035109_833953_D660853C 
X-CRM114-Status: GOOD (  23.14  )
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

Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
Cc: stable@vger.kernel.org
Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---
 drivers/base/core.c    | 25 ++++++++++++++-----------
 include/linux/device.h |  2 ++
 2 files changed, 16 insertions(+), 11 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 44f79f427b6b..693c5d645f83 100644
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
@@ -1278,12 +1278,9 @@ void device_links_supplier_sync_state_resume(void)
 		goto out;
 
 	list_for_each_entry_safe(dev, tmp, &deferred_sync, links.defer_sync) {
-		/*
-		 * Delete from deferred_sync list before queuing it to
-		 * sync_list because defer_sync is used for both lists.
-		 */
 		list_del_init(&dev->links.defer_sync);
 		__device_links_queue_sync_state(dev, &sync_list);
+		put_device(dev);
 	}
 out:
 	device_links_write_unlock();
@@ -1300,8 +1297,10 @@ late_initcall(sync_state_resume_initcall);
 
 static void __device_links_supplier_defer_sync(struct device *sup)
 {
-	if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(sup))
+	if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(sup)) {
+		get_device(sup);
 		list_add_tail(&sup->links.defer_sync, &deferred_sync);
+	}
 }
 
 static void device_link_drop_managed(struct device_link *link)
@@ -1587,7 +1586,10 @@ void device_links_driver_cleanup(struct device *dev)
 		WRITE_ONCE(link->status, DL_STATE_DORMANT);
 	}
 
-	list_del_init(&dev->links.defer_sync);
+	if (!list_empty(&dev->links.defer_sync)) {
+		list_del_init(&dev->links.defer_sync);
+		put_device(dev);
+	}
 	__device_links_no_driver(dev);
 
 	device_links_write_unlock();
@@ -1867,7 +1869,7 @@ static int fw_devlink_dev_sync_state(struct device *dev, void *data)
 	dev_warn(sup, "Timed out. Forcing sync_state()\n");
 	dev_set_state_synced(sup);
 	get_device(sup);
-	list_add_tail(&sup->links.defer_sync, data);
+	list_add_tail(&sup->links.sync_list, data);
 
 	return 0;
 }
@@ -3249,6 +3251,7 @@ void device_initialize(struct device *dev)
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


