Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D302606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 17:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PFdbsUrH;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SorwG6Vb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oHRvMrklMG5vgEN5kbTwKVbdEQQBMlsgmFZnD5b7UIo=; b=PFdbsUrHHHvkdLbaGrCPcnPUiK
	5iidWak0P3/N8NNsQfDRjHI3yxD0HlOxqKOMl3ZXFk7pOqziLIMmvhDnPx8Iqct1MYFfyZCPjcWmr
	CQIROfiXKuN6Ti4VqZUoReZ1qbaPS1INDyTImwLzf82W4PJ7z/tSXXjPvlP9e9FlYoomZBJDcLqJb
	ItdlEKxGLnkh0pO8b7HJyO9KpAWTPr08lyNhIb0iqOlTuhbooOk09KbXtnKWP6fmktHMuOs1M3bPR
	a1ANuTMIXivJR+8zwdgFU033mNUz7O5Wg4mxF7WXw27jZ/lE7iEBn4qf5NX0c5NDgiiL5KJzZLXak
	1+cUdm3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5TU-00000005W9V-2mkW;
	Mon, 30 Nov 2026 17:47:36 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5TR-00000005W8W-376P
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 17:47:35 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0E2EF1516;
	Mon, 30 Nov 2026 09:47:30 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7801B3F86F;
	Mon, 30 Nov 2026 09:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796060852; bh=72/gzmpVp4EqDP9JjvG4c3fLNFV2MOLyX0hxYuKECes=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=SorwG6VbcaiCM2BvqDiB4LQMCiU6OLaflY42xIGOxh8iAueH8+PaJy3R8vJ/fZRMA
	 FdBgjyg5SK4gSxtR7X60cUjsp0dSTq9m973pvSrpvulDmVFjxzKW0VP1JMHDGNtWzL
	 7otCgKHt3+PRBkWPEP3GwxiclIMITOrE1DRQjJHE=
Date: Mon, 30 Nov 2026 17:47:28 +0000
From: Leo Yan <leo.yan@arm.com>
To: Amir Ayupov <aaupov@fb.com>
Cc: James Clark <james.clark@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Daniel Pereira <danielmaraboo@gmail.com>,
	coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 3/4] coresight: perf: Filter sources lacking the
 selected configuration
Message-ID: <20261130174728.GN861809@e132581.arm.com>
References: <cover.1795196854.git.aaupov@fb.com>
 <7ba910406fc81e09d31e9c6f3909012b9b85bf22.1795196854.git.aaupov@fb.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7ba910406fc81e09d31e9c6f3909012b9b85bf22.1795196854.git.aaupov@fb.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_094734_228885_B6F77942 
X-CRM114-Status: GOOD (  17.08  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 10:54:33AM -0800, Amir Ayupov wrote:

[...]

> diff --git a/drivers/hwtracing/coresight/coresight-etm-perf.c b/drivers/hwtracing/coresight/coresight-etm-perf.c
> index 09b21a711a8764..2d64c3314c0bad 100644
> --- a/drivers/hwtracing/coresight/coresight-etm-perf.c
> +++ b/drivers/hwtracing/coresight/coresight-etm-perf.c
> @@ -350,6 +350,7 @@ etm_event_build_path(struct perf_event *event, int cpu,
>  {
>  	struct coresight_path *path = NULL;
>  	struct coresight_device *source, *sink;
> +	u32 cfg_hash = ATTR_CFG_GET_FLD(&event->attr, configid);
>  	int ret;
>  
>  	source = coresight_get_percpu_source_ref(cpu);
> @@ -361,6 +362,9 @@ etm_event_build_path(struct perf_event *event, int cpu,
>  	if (!source)
>  		return NULL;
>  
> +	if (cfg_hash && !cscfg_csdev_can_activate_config(source, cfg_hash))
> +		goto out;

Can we reuse cscfg_csdev_enable_active_config() for the check?

@@ -535,7 +533,7 @@ static void cscfg_set_configs_available(struct cscfg_config_desc **config_descs)
 
        if (config_descs) {
                for (i = 0; config_descs[i]; i++)
-                       config_descs[i]->available = true;
+                       smp_store_release(&config_descs[i]->available, true);
        }
 }
 
@@ -1119,8 +1117,16 @@ int cscfg_csdev_enable_active_config(struct coresight_device *csdev,
        raw_spin_lock_irqsave(&csdev->cscfg_csdev_lock, flags);
        list_for_each_entry(config_csdev_item, &csdev->config_csdev_list, node) {
                config_desc = config_csdev_item->config_desc;
-               if (((unsigned long)config_desc->event_ea->var == cfg_hash) &&
-                               cscfg_config_desc_get(config_desc)) {
+               if ((unsigned long)config_desc->event_ea->var != cfg_hash)
+                       continue;
+
+               /* Pairs with cscfg_set_configs_available() after loading */
+               if (!smp_load_acquire(&config_desc->available)) {
+                       err = -EBUSY;
+                       break;
+               }
+
+               if (cscfg_config_desc_get(config_desc)) {
                        config_csdev_active = config_csdev_item;
                        csdev->active_cscfg_ctxt = (void *)config_csdev_active;
                        break;

Please see whole change suggest by AI: https://termbin.com/fjkw3 (it
also tries to fix a race condition).

@Mike, does this seem feasible to you? I'd prefer not to introduce new
interfaces here.

