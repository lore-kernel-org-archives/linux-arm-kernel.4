Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD06B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 11:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4CwQUXpy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4e6fGO3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+8OZ6L5krR90jdDe0Rioazt7mPXW8qaDNYL/k3LQDvI=; b=4CwQUXpyRGy8Ve
	yjOvdwWNum33yn38R1t7A0pEbMvcb7MyBIIsvJ5F7FPfz0qNsLYhKnrvulycvwDpRai6v6ioeDcEz
	zr5RTLCdOHh8VSKgh0JAROxMHxwSwOHt6TFB/5XhM2TOUg4YPStRouvBYJkvFmHGlzN4dXBrHL7mc
	qyvPplw9Qw4ZWNGsP/mCcUh0d+g5oUhNs7UalZsEMFJ8if3F7/gpXEqarDT2W9qjEUeqVKKDIJOso
	v18Wv7TS1kKxJnKN66w8k7ZlHyFrYPVMQMAfEA2ePgoY2gUShqw6sjnxFl7eqQ+0uNBshGA5DX82C
	e76VESRsdWGheX2hh9DQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhm2l-00000000bgW-04CY;
	Sun, 27 Dec 2026 11:04:03 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhm2h-00000000bgC-3nJH
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 11:04:01 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38abd922fc3so6941551eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 03:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798369438; x=1798974238; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+8OZ6L5krR90jdDe0Rioazt7mPXW8qaDNYL/k3LQDvI=;
        b=L4e6fGO3A8hvXGVbIbbacDGQM+Ovr/33joDg4WtHGIRxH6JkJ245V6jYIMr/W3398b
         VKh0YOGtt1QmBo51gIdlcBrBbyqSeIRgEaEChQY/svaU2cwt3paJY+IfOh9hXdGSI/pW
         hvLxpORl9kB6tsH5Y01mNVkIuwnZ0eZK8KA3sN18qYpZ0tyRwUu4BQEkgPUMPEqa01+N
         WPbtl/2CuO2ZkSs4814S62+Y5V/+PB0S2xbZzZqfC2FId4FgU7IYuVnDBvIDwuG/ucly
         IuWuKHfq7Y9B43M0z55CuETc8IM5D4xuh/qhhEHAYV6UiBMUQlzTx/z4lnhlNkaZnX6J
         bABA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798369438; x=1798974238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+8OZ6L5krR90jdDe0Rioazt7mPXW8qaDNYL/k3LQDvI=;
        b=C5wfqUMQsI3vvcPhLN2VTT8z+87BFbnAAzKmms8ZSLQsTQA+u1kBcAgpZ+eHsRjBUt
         fVnlcelOIRnuDu3JH1XBmhMnYAnZYIWS85xmj7OVITQkM1Vox3V8H42T36aph/f3EajF
         3a4ToSR1RkrAIyJ+219Ed2Xpr2t8FIcgnyjDgJvC0uOGz10DFdqQ55M47tcOAeh/+tlw
         PEVDuJsMOwlc1O7WluOTpZ2Ky0Uq3yax5fyq+lcR1nQpVWotMOOYtc1DbHSidde6ESg+
         ifXjUST8Lw2wxsSZ4MLrT5nNlgD41j32xaIL4Dcid1vg3Eci9JF/gxicNo70GNBtl/CM
         jFGw==
X-Forwarded-Encrypted: i=1; AL+hErHIHgFET97Pcre/vo01zt2FdaKwU7eeVWTolha3Bohr/vXAZaUEGut5e37CZDeuXNLITQBfxNAsN9jgDkdPjHIL@lists.infradead.org
X-Gm-Message-State: AB4q+uFfRwPStRLPamKrkHNKqHnQzCvv0T3FFKW79r+WplqkkaFj4lsX
	56RnMSOacEu2BVS7WpRumkyc1J+nEathytQhNXXgUypY66TOFWFe5HP/
X-Gm-Gg: AZFdTZcNASje5d6u4tV6rq+8ca1uS5bOJYXZ02oadR//+RnaSy+F7uqOW0LSmKGGIKg
	3Hoo6o5LoriudEw83QdAB3poRMKhmG+c5KJgW9KAxTB8WfZDAd0DJTBydLyYLRXb7LT/52pvayQ
	/Rrt07TK5GIOa7tCA18c66PqNRvNYQ6x7Xcit5+3QdkhLhmR6c5E8k1LvKyn2PvRs4CkSz6KRRq
	PJPzkqgLv2HwG13C9/NXMFPi61ZsTcCbizQy3WIrXybDN3edvB6XVkHA9jTcleLKpWewfupVtB/
	T92pbsWBCJBlGyPMAzmJ/rtf1wRGNHSosIeYBoDhwseInfwloGEZA48wgD/xu3ynKuDAxED7FEy
	KOgKiTubCI6L1xbtK+Qg2bV1Zu2j5veuEfpDwBAm5prNDTIPLISivclqusAcmT7VLAMcre2WYUq
	vShvJLqVSOnasdPksSSjWVbCJi6R+gBPfmkGAA6TWbWekGTytnSfcFlsPFwfoHRac/8sQhHslZg
	lv6zhCxxhonLLuoZcpLVJjVgqIjFVeIY8XRzd4+MFglPMyY1qZQjhNrpp6YYjyyHrunZhKHifso
	1xNCnT0r6VeeeRn3X+e1q0olapUR7Mpi5bLSsRKzTay8J6pHU7YkSvW5ris5pS3AkBM8yAf6huZ
	Pe29If5F8hRfk9O+Hnps1SfqPEv0k1/5fYeahZ9QEOyDzGYWk5ePPEfQGgEJ9chUI6v0=
X-Received: by 2002:a05:693c:88c6:20b0:38d:3263:e359 with SMTP id 5a478bee46e88-38d3263e682mr6262728eec.29.1798369438227;
        Sun, 27 Dec 2026 03:03:58 -0800 (PST)
Received: from gmail.com ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm32258159eec.11.2026.12.27.03.03.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:03:57 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: Haris Okanovic <harisokn@amazon.com>
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Will Deacon <will@kernel.org>,
	"Mark Rutland" <mark.rutland@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	"Ingo Molnar" <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/3] perf/core: Allow userspace to select a device PMU's CPU
Date: Sun, 27 Dec 2026 19:03:47 +0800
Message-ID: <20261227110348.3336895-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209204223.2830795-3-harisokn@amazon.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_030400_110772_A103990D 
X-CRM114-Status: GOOD (  34.74  )
X-Spam-Score: 0.6 (/)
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 9 Dec 2026 14:42:22 -0600 Haris Okanovic <harisokn@amazon.com> wrote:

> perf core picks the CPU a "device" PMU (PERF_PMU_SCOPE_DEVICE) is
> counted on when the PMU registers, and perf_try_init_event() then binds
> every event to it. That choice is only revisited on CPU hotplug and
> there is no way for users to set it explicitly, so in practice the PMU
> stays wherever it was first placed.
> 
> All of the PMU's recurring work therefore lands on one CPU. This is
> problematic on systems which reserve particular CPUs for latency
> sensitive work or confine background activity to a chosen set of
> housekeeping CPUs.
> 
> Make the 'cpumask' attribute writable for device scope, allowing users
> to rebind PMU devices outside of hotplug by writing an arbitrary CPU
> set. The same migration rules apply: user chosen CPU sets must contain
> an online CPU that's accepted by the PMU driver's filter. Writes fail
> with -ENODEV when none of the given CPUs satisfy these constraints.
> 
> The attribute expresses a preference rather than a guarantee. Hotplug
> may still move the PMU, e.g. when the user chosen CPU is offlined.
> 
> Signed-off-by: Haris Okanovic <harisokn@amazon.com>
> ---
>  kernel/events/core.c | 68 ++++++++++++++++++++++++++++++++++++++++++--
>  1 file changed, 65 insertions(+), 3 deletions(-)
> 
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index cd39c8e48f64e..ce89e7a175681 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -19,6 +19,7 @@
>  #include <linux/hash.h>
>  #include <linux/tick.h>
>  #include <linux/sysfs.h>
> +#include <linux/delay.h>
>  #include <linux/dcache.h>
>  #include <linux/percpu.h>
>  #include <linux/ptrace.h>
> @@ -48,6 +49,7 @@
>  #include <linux/parser.h>
>  #include <linux/sched/clock.h>
>  #include <linux/sched/mm.h>
> +#include <linux/sched/signal.h>
>  #include <linux/proc_ns.h>
>  #include <linux/mount.h>
>  #include <linux/min_heap.h>
> @@ -12982,7 +12984,60 @@ static ssize_t cpumask_show(struct device *dev, struct device_attribute *attr,
>  	return 0;
>  }
>  
> -static DEVICE_ATTR_RO(cpumask);
> +/*
> + * Move a device PMU to one of the CPUs written here. The PMU gets the final
> + * say: the write fails if it cannot be counted on any of them.
> + */
> +static ssize_t cpumask_store(struct device *dev, struct device_attribute *attr,
> +			     const char *buf, size_t count)
> +{
> +	struct pmu *pmu = dev_get_drvdata(dev);
> +	cpumask_var_t requested;
> +	ssize_t ret;
> +
> +	if (pmu->scope != PERF_PMU_SCOPE_DEVICE)
> +		return -EOPNOTSUPP;
> +
> +	if (!zalloc_cpumask_var(&requested, GFP_KERNEL))
> +		return -ENOMEM;
> +
> +	ret = cpulist_parse(buf, requested);
> +	if (ret)
> +		goto out;
> +
> +	/*
> +	 * Never wait for pmus_lock here: this write holds the attribute's
> +	 * kernfs active reference while perf_pmu_register() holds pmus_lock
> +	 * across pmu_dev_alloc(). Drop the reference and retry.
> +	 */
> +	if (!mutex_trylock(&pmus_lock)) {
> +		usleep_range(5000, 10000); /* avoid busy looping */
> +		ret = restart_syscall();
> +		goto out;
> +	}
> +
> +	/*
> +	 * The PMU may have been unregistered, or have failed to register,
> +	 * since this attribute was opened. Nor is there any point in moving
> +	 * one while the system is shutting down.
> +	 */
> +	if (READ_ONCE(perf_shutting_down) ||
> +	    idr_find(&pmu_idr, pmu->type) != pmu)
> +		ret = -ENODEV;
> +	else
> +		ret = perf_pmu_set_cpu(pmu, requested);


Doesn't this undo PERF_EVENT_IOC_DISABLE?

__perf_pmu_remove() picks up disabled events too, and
__perf_pmu_install_event() sets them to INACTIVE even if they
were already OFF before the migration.

This can already happen on hotplug. Can we fix it separately
before making cpumask writable?


> +
> +	mutex_unlock(&pmus_lock);
> +
> +	if (!ret)
> +		ret = count;
> +out:
> +	free_cpumask_var(requested);
> +
> +	return ret;
> +}
> +
> +static DEVICE_ATTR_RW(cpumask);
>  
>  static struct attribute *pmu_dev_attrs[] = {
>  	&dev_attr_type.attr,
> @@ -13001,8 +13056,15 @@ static umode_t pmu_dev_is_visible(struct kobject *kobj, struct attribute *a, int
>  		return 0;
>  
>  	/* cpumask */
> -	if (n == 3 && pmu->scope == PERF_PMU_SCOPE_NONE)
> -		return 0;
> +	if (n == 3) {
> +		/* Writable; the core picks the CPU. See cpumask_store(). */
> +		if (pmu->scope == PERF_PMU_SCOPE_DEVICE)
> +			return a->mode;
> +		if (pmu->scope == PERF_PMU_SCOPE_NONE)
> +			return 0;
> +		/* A scope cpumask follows the CPU topology; read-only. */
> +		return 0444;
> +	}
>  
>  	return a->mode;
>  }
> -- 
> Haris Okanovic
> AWS Graviton
> 
> 


