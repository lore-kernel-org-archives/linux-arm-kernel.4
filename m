Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3909D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 09:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2KTZUT/c;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V6yMhdLM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kTaa2WGYvnKPycfafYEYCeVKIvcfMJtuCpZdt4hh3Ik=; b=2KTZUT/cTrPKvjMPqK8CrHaby2
	F6P/fOH24bttMqayGws97VXfLo7XneHWGf1HfSptP0olPMFitgqLXxC+sARNOa+kpMC0fDhZWR5NG
	tb0j1sjOOyw0uqA6QUbCKlUVL4ljrcZMrucQdbzoHTGDjJykMF7dIHBBMJEvzJFCeeXgkYeY7VIRS
	S0yE0H6qHwfRVCLeOofe8BvBKse9jkiauwSeXosC/bWkGMMP9pIeWk8r8AGBwT6ofrEAQUzYISbRf
	TLFzouSIl3fwfTgP56vKSPeKcHHBTJ/1oGwOFE/r0oE0FP/lVuMj2hJQ2qozJLcyrAdNTvAWfZ8DW
	9KPZiQHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKFz-00000007D8k-2sjO;
	Tue, 01 Dec 2026 09:34:39 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKFy-00000007D89-3Ier
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 09:34:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4E29B4084A;
	Tue,  1 Dec 2026 09:34:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95DDF1F0089F;
	Tue,  1 Dec 2026 09:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796117677;
	bh=kTaa2WGYvnKPycfafYEYCeVKIvcfMJtuCpZdt4hh3Ik=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V6yMhdLM3wZvaBFA5VUQ1UoQd+UGLiJNxckilVBod1MdngJLjgZqb6K+spZ7XiBd4
	 g/YVvMa/X6nff9QC1h9RPr8Pu/WN3xsswnyVWgmK7eWa2shZ1brsxzj/7zlLJ/orEI
	 M4gLA9m4p76a02XQGhdVCccksCBMUlgwDNpfhn8wQE1sUQDPvyV7GJKkXFkxKKYk04
	 7f48Swa+LjUPVDh3mBkicIxBhwWry4gqF9DL6szbmKsvT6hCzQKnFNJVIB6OqsXp1b
	 WacvYQg2xzJlvJ61iMv4QE7JGxYhpdV0KNXlDm7T/yohQCC7of2zqrXl0JhIXlLyQu
	 1qDRTESOgSLIQ==
Date: Tue, 1 Dec 2026 09:34:31 +0000
From: Will Deacon <will@kernel.org>
To: Leo Yan <leo.yan@arm.com>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	coresight@lists.linaro.org
Subject: Re: [PATCH 1/2] perf: arm_spe: Order padding before publishing AUX
 head
Message-ID: <aw6Up9Vkx6XQU1b8@willie-the-truck>
References: <20261015-add_barriers_for_perf_aux_output_skip-v1-0-5847d0578859@arm.com>
 <20261015-add_barriers_for_perf_aux_output_skip-v1-1-5847d0578859@arm.com>
 <awnPG6QADpRAgEzx@willie-the-truck>
 <20261127211413.GH861809@e132581.arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127211413.GH861809@e132581.arm.com>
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

On Fri, Nov 27, 2026 at 09:14:13PM +0000, Leo Yan wrote:
> On Fri, Nov 27, 2026 at 06:42:35PM +0000, Will Deacon wrote:
> 
> > > @@ -487,8 +487,11 @@ static void arm_spe_pmu_pad_buf(struct perf_output_handle *handle, int len)
> > >  	u64 head = PERF_IDX2OFF(handle->head, buf);
> > >  
> > >  	memset(buf->base + head, ARM_SPE_BUF_PAD_BYTE, len);
> > > -	if (!buf->snapshot)
> > > +	if (!buf->snapshot) {
> > > +		/* Order the padding stores before publishing the new aux_head. */
> > > +		smp_wmb();
> > >  		perf_aux_output_skip(handle, len);
> > > +	}
> > 
> > This looks correct to me, but I wonder if it should be handled by
> > perf_aux_output_skip() instead? arm_spe_pmu_pad_buf() is called from a
> > bunch of places in the driver, including in conjunction with
> > perf_aux_output_end(), which looks like it already has the necessary
> > memory barrier. So doing it here seems weird inconsistent to me.
> 
> As I mentioned in the cover letter, the choice of barrier depends on the
> CPU memory model and the trace hardware. Perf deliberately leaves that
> choice to the AUX driver [1].

No it doesn't. The padding is written using store instructions from the
CPU, so they are ordered just like every other store instruction.

Will

