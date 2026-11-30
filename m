Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE4A606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VUQe9Ofn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=AY7YXxDl;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=XmXTYPBZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EuuOifP6l+8Y4hWqIrZetFpxSGHAc0hwVqahTjOU6iM=; b=VUQe9OfnwNVcHJ
	tEmpVhDkdF3qVqjMS4XphwgR5FGQuXyiOFt43vaKcH1lQ8Z2dqC7npJSfz4MT2WaVQKvujd5cInmv
	Q0LnsSCek2E1+Y/wiQLwQYtqLhX2Qtj5y1FTOwN4JqrAL5cPPjYJ/K4axUEeflw+xBnCNGL2xVoEz
	iQ4J/tQ0MsIA47NXuWPVZh3S0wftSPl2aCwr9ZzMi5IzX9yyd+mjBzCSSKw7xP9zzmvEcFzkrFreX
	Bt+Hl8eFPH9HhOxrgEDbxuzsjvQJJYoV0wdqGKhkQlJccX/2oWbxhcqad+Z2z1iOqYn5QvxArMqtv
	lrusvwP1VUnRvFzW7fBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrAf-00000002y25-1jWH;
	Mon, 30 Nov 2026 02:31:13 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrAP-00000002xiy-2IvT
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 30 Nov 2026 02:30:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=EuuOifP6l+8Y4hWqIrZetFpxSGHAc0hwVqahTjOU6iM=; b=AY7YXxDl6hZrtCeBRCxe5TssXx
	F+/ReNfTbbxD0GaWRbr65e1wTecYxJLg+0bC9Zo14ZfcQTKXoENntvtnjyCctFbJsundj/Zrq4ged
	XF+cUCT+oMXHA9uDuRIXuCtfgOL9VkiyS+FJ8qrUSiPAvcUdZphT7w0KJeLea5PBDFdmnyomKYalJ
	Xu0II41RcaYcVH/IAHo6DbB3yr8EniuhVoWRMMMXL/BsPJoOloxyJ7W3YUqd/RsOpS3MziuG7jhjO
	sOD6PKsv5kLMtnCUX8QSHWw9Ubzb+jbwoWYeWyw0b2dYJyC8jwkUCV3F01GJeOFOUdbp4oiPZzdCr
	o2ZXYXzw==;
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrAJ-00000009PTj-43CC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:30:55 +0000
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-cd69954c755so7118193a12.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 18:30:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005849; x=1796610649; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EuuOifP6l+8Y4hWqIrZetFpxSGHAc0hwVqahTjOU6iM=;
        b=XmXTYPBZ4I4wr2e805/67DB9vtSFyRmO8q69EIEh1Qp+JEw6wnx9Ad5ZJuOZY212ak
         irQXOF/uUYQFWFrooNFmr7BbLDiD+kE8GU/LAR+ZOKs+5QnZwyU3AbpIjlRgCkFXS+PG
         oTPPVzGTQmLSbXZ8Q0NeSN57KV2jRD1Wdc8Rr8Y7ZIBiTp5ErQdlk1JY2gncJmH/4yLY
         FDbx0z/ugpWHh4wrtsJgt5vxdIXI74mWM0XbvfYXnAxWChzPqSJVMPp/wOkABXxa2piu
         UeJz9zYcfuaBsyo+7yzAfD+Z7UAtQrgycb3DIK+BIkYEa+xOU50nRgDBbVHKbHKXHm8/
         WIcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005849; x=1796610649;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EuuOifP6l+8Y4hWqIrZetFpxSGHAc0hwVqahTjOU6iM=;
        b=r3GDG2oqBHjkUlLlJ6rtcpFmTL9cQp6wNbi4eZ5T+E0NMgyYyB63VU2Fd0YMhbKwF0
         ZTuXk90Vz9kkQ/uczyhGnESiGZNvbIVXtIN+X1PYtvuzsCZwtL9ccA0d0woGvwd1T8lM
         fTOShUpvIXHOsv8iRF4OiESIqCeo3C/8jIZ2d1+5zNQBVmE9vSz61jWepf5rIz8bVn3w
         4Mflyuy7HM+UwWuundlkdEDv/2USs5AAa+2bT3DqDb3TC2wljYC+S+ZAcqF8PT2Z/IrP
         q2VLvk3IV6MvSwtAV8oR1OuvljCD0dGR7mbGgCA+5pbi0oOJg9RCnuQzH3lM6HvD6wn8
         YQKA==
X-Forwarded-Encrypted: i=1; AL+hErEs78QJy8rky2M2D2kSpVzR4l+O91cEzT9N0RFNwJXxUknztlioSfyDq+7CAQF6Z4aLd0KWcFY2Q9qsBA/RrHA4@lists.infradead.org
X-Gm-Message-State: APuU4Z/TUGoS7abzrqeHQP7KoMSz5qt3eQ2zc9+tO4cJbTcCIW0Pukml
	yT0MidlvMq99rWOlQn7n6LRo/O+Ju/nm1o2f+9PkCEJkpegKV6SjmtBmprfJyeDUUbg=
X-Gm-Gg: AZFdTZfFXV6AvLZcMmSV9GM/Bw6oGyrsgSWND6ote1OiMKAoAC6ZBqxVhIW8YGd/mYo
	NbVvUEsCS7AXqMxdOzBCq+/RojE4t+VpEXTErWj9fL28yCbD/oFJO4lZ6tNYJbJc+Tj6Xx+AU64
	LhBrfOSQPREezRx7AKbhhiNhbaPQWlWESppRHlh/SpVxbwNgipr4pRxXy21Ze1UWofADf3OdQq5
	JnbgU+WRqzWoMb6Al0Gjy4b7bA3A0LFyjk5nSLFAQer6YVT9My0v4TJ84Vqyub52Oas/KoLxbcP
	cYHq61ToYfWvTWe4p2lFfH+yUD6iAl/vuoddif1sQ8Nm3hP+/7v5r4ztT3uW9IC0Jk+bT0oUVDR
	MUYoQPSlMZXM4q/z96VFPCQPfVbzuWB99hhCKxySfLS8VxZtataT7efozNzauTCFyBK8PwE9l2m
	wrE7CKOExaOTGd4ETrrgepr3ec6uYsl8bhTMslUJGEMeKo+VSqow/grGLFnhCBLDXis0mj1nCSN
	4bRR843mFG6hHVRq5GR1zCAxb1XWxGirhSxTtRAp6xCpBt/zqf/TdCt0aO8Vttz1ZgK/FElTdy6
	Q8chwfT+YvUI/ZJpm5UI3ON169thdshlGvgNvsd8T+PpbFjatwnH9UBxCB2b9BsM7AT7
X-Received: by 2002:a17:90b:39a3:b0:3a0:9c9d:eb18 with SMTP id 98e67ed59e1d1-3b41cb20e66mr35197124a91.54.1796005849271;
        Sun, 29 Nov 2026 18:30:49 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:48 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Cc: Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [RFC PATCH 05/13] arm_mpam: Select PARTID narrowing per component
Date: Mon, 30 Nov 2026 10:29:21 +0800
Message-Id: <20261130022929.71748-6-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_023052_300610_9F1B3EA3 
X-CRM114-Status: GOOD (  15.26  )
X-Spam-Score: -0.2 (/)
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

A component may contain RIS from more than one MSC. It can use PARTID
narrowing only when every MSC provides internal PARTIDs; otherwise the
same request PARTID would be mapped on some paths and used directly on
others.

All RIS in an MSC share one PARTID mapping table, even when they belong
to different components. Select narrowing only when every component
connected to that MSC can use it; otherwise keep those components on
direct indexing.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 73 +++++++++++++++++++++++++++++++++
 drivers/resctrl/mpam_internal.h |  2 +
 2 files changed, 75 insertions(+)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index e2791d5368765..7cf4f4eece192 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -2831,6 +2831,78 @@ static void mpam_enable_merge_class_features(struct mpam_component *comp)
 		mpam_clear_feature(mpam_feat_mbw_min, &class->props);
 }
 
+static bool mpam_component_all_mscs_narrow(struct mpam_component *comp)
+{
+	struct mpam_vmsc *vmsc;
+	bool found = false;
+
+	if (comp->class->type == MPAM_CLASS_UNKNOWN)
+		return false;
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		if (!vmsc->msc->nr_intpartids)
+			return false;
+		found = true;
+	}
+
+	return found;
+}
+
+bool mpam_component_uses_partid_narrowing(struct mpam_component *comp)
+{
+	return comp->uses_partid_narrowing;
+}
+
+static bool mpam_component_shares_direct_msc(struct mpam_component *comp)
+{
+	struct mpam_vmsc *vmsc;
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		struct mpam_msc_ris *ris;
+
+		list_for_each_entry(ris, &vmsc->msc->ris, msc_list) {
+			struct mpam_component *other = ris->vmsc->comp;
+
+			if (other->class && other->class->type != MPAM_CLASS_UNKNOWN &&
+			    !other->uses_partid_narrowing)
+				return true;
+		}
+	}
+
+	return false;
+}
+
+static void mpam_enable_set_partid_narrowing(struct list_head *classes)
+{
+	struct mpam_component *comp;
+	struct mpam_class *class;
+	bool changed;
+
+	lockdep_assert_held(&mpam_list_lock);
+
+	list_for_each_entry(class, classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list)
+			comp->uses_partid_narrowing =
+				mpam_component_all_mscs_narrow(comp);
+	}
+
+	/* An MSC has one mapping table, including when components share it. */
+	do {
+		changed = false;
+		list_for_each_entry(class, classes, classes_list) {
+			if (class->type == MPAM_CLASS_UNKNOWN)
+				continue;
+			list_for_each_entry(comp, &class->components, class_list) {
+				if (!comp->uses_partid_narrowing ||
+				    !mpam_component_shares_direct_msc(comp))
+					continue;
+				comp->uses_partid_narrowing = false;
+				changed = true;
+			}
+		}
+	} while (changed);
+}
+
 /*
  * Merge all the common resource features into class.
  * vmsc features are bitwise-or'd together by mpam_enable_merge_vmsc_features()
@@ -3206,6 +3278,7 @@ static void mpam_enable_once(void)
 	mutex_lock(&mpam_list_lock);
 	do {
 		mpam_enable_merge_features(&mpam_classes);
+		mpam_enable_set_partid_narrowing(&mpam_classes);
 
 		err = mpam_register_irqs();
 		if (err) {
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 90430bd208ee8..25744cefe43f3 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -371,6 +371,7 @@ struct mpam_config {
 
 struct mpam_component {
 	u32			comp_id;
+	bool			uses_partid_narrowing;
 
 	/* mpam_vmsc in this component */
 	struct list_head	vmsc;
@@ -515,6 +516,7 @@ int mpam_reset_class_locked(struct mpam_class *class);
 
 int mpam_apply_config(struct mpam_component *comp, u16 partid,
 		      struct mpam_config *cfg);
+bool mpam_component_uses_partid_narrowing(struct mpam_component *comp);
 
 int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		    enum mpam_device_features, u64 *val);
-- 
2.39.2 (Apple Git-143)


