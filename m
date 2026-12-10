Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D4E606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 20:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JwOtguAn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Llk7IFWR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m5n9sHS2TbREDQp2aqmduLEAQvNoIFzQBNmqTXLls3k=; b=JwOtguAnbwI3SPyRX/0sWeMCpn
	ndBJwnCVidr97XWJ/8O7sAqd1/j/vZqdO0whZ/888BAe1Arbhvpz3M3xKOMU8vS3kp0wyKS9SmWHU
	FPEMGaEQTlc3spRl1RaVTwPIkPQNa5kE9DiIw3RCl0anYL/QaJO0tnz1fWBs3ls1R/ZWXGssROj0f
	suHvVfukhwFRWnc7c06KlQKYBS5TznFWLj70yKzcqkN+JIJItXqZstPuQa/KsHANLo2AN/xRIp0Bi
	twNVzUTaZIY4aDcmVZH2kP1VSYx61AkevHYicJkSaZ8PCOmreXIO426oRZLRxGR4xde1/u5Jik7L7
	Ld1b/FPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkZc-0000000GWBV-0e8j;
	Thu, 10 Dec 2026 20:17:04 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkZa-0000000GWBL-3SFL
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 20:17:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EE26F601C7;
	Thu, 10 Dec 2026 20:17:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDF7F1F0092B;
	Thu, 10 Dec 2026 20:17:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933821;
	bh=m5n9sHS2TbREDQp2aqmduLEAQvNoIFzQBNmqTXLls3k=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Llk7IFWR9AeqrW+3UFUuM+hFjGMzsJuEvgAMY/jaJTRgsDZ/XkXfNZGBPtzmwmVAp
	 SWXjMppwO8fbII9rvluiPdQnM8deS9jG7SDytv9bZEFrLE2oxI/iBWMz7jmOnE1Ryw
	 sK2kLsfIyeyyxyf1Ekh4KIVh8OzlwJ8ieAFFqQn7i3dC33ekVTkajAwqbRZttwTY/q
	 eTg4+4yRDaOr6KYPBNNSCkY7td7J7XAMp4oI+M9/nJGKwhSOroNWDp8P0B/EKSlaQF
	 n1ArVdy/oWLWOxs7Vaxr0WLgvSPBdfAny/CgNwh3Ppv+q00LZ3XjB+BTMD6TYcI3pk
	 yM89BxAoALNqw==
From: Thomas Gleixner <tglx@kernel.org>
To: Zxyan Zhu <zxyan0222@gmail.com>, Richard Cochran
 <richardcochran@gmail.com>, John Stultz <jstultz@google.com>, Jonathan
 Corbet <corbet@lwn.net>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S .
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Maxime
 Chevallier <maxime.chevallier@bootlin.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Stephen
 Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, Maxime
 Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Russell King <rmk+kernel@armlinux.org.uk>,
 Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, Huacai Chen
 <chenhuacai@kernel.org>, Zxyan Zhu <zxyan0222@gmail.com>
Subject: Re: [RFC net-next 1/3] ptp: add shared-memory mmap for physical PHC
In-Reply-To: <20261210123421.2340826-2-zxyan0222@gmail.com>
References: <20261210123421.2340826-1-zxyan0222@gmail.com>
 <20261210123421.2340826-2-zxyan0222@gmail.com>
Date: Thu, 10 Dec 2026 21:16:58 +0100
Message-ID: <87mrqchow5.ffs@fw13>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10 2026 at 20:34, Zxyan Zhu wrote:

> Add a generic PTP-core facility that exposes a per-PHC read-only
> miscdevice (/dev/ptp_mmapN) carrying a phc_mmap_abi page, refreshed
> periodically via the clock's cross-timestamp callback.  Userspace maps
> the page once and reads the PHC time without a system call,
> interpolating the last refreshed counter/time pair via the system
> counter (cntvct_el0 on arm64, TSC on x86).

This explains WHAT the patch is doing but lacks an explanation for the WHY.

>  drivers/ptp/Makefile             |   2 +-
>  drivers/ptp/ptp_clock.c          |   9 +
>  drivers/ptp/ptp_mmap.c           | 317 +++++++++++++++++++++++++++++++
>  drivers/ptp/ptp_mmap.h           |  18 ++
>  drivers/ptp/ptp_private.h        |   3 +
>  include/linux/ptp_clock_kernel.h |   5 +
>  include/linux/timekeeping.h      |  17 ++
>  include/uapi/linux/phc_mmap.h    |  32 ++++
>  kernel/time/timekeeping.c        |   2 +

This is not how it works. If you need extensions in the timekeeping
code then they want to be in a seperate patch with a proper explanation
why they are required.

> diff --git a/include/linux/timekeeping.h b/include/linux/timekeeping.h
> index efa9442aaeef..90c920c0ce77 100644
> --- a/include/linux/timekeeping.h
> +++ b/include/linux/timekeeping.h
> @@ -288,6 +288,8 @@ static inline bool __must_check ktime_get_aux_ts64(clockid_t id, struct timespec
>   * @cs_id:		Clocksource ID
>   * @hw_csid:		Clocksource ID of the underlying hardware counter for derived
>   *			clocksources which implement the read_snapshot() callback.
> + * @mult:		Cycle to nanosecond multiplier of the monotonic clocksource
> + * @shift:		Cycle to nanosecond divisor (power of two)

No. That's a kernel internal detail.

>   * @clock_was_set_seq:	The sequence number of clock-was-set events
>   * @cs_was_changed_seq:	The sequence number of clocksource change events
>   * @valid:		True if the snapshot is valid
> @@ -303,6 +305,8 @@ struct system_time_snapshot {
>  	ktime_t			monoraw;
>  	enum clocksource_ids	cs_id;
>  	enum clocksource_ids	hw_csid;
> +	u32			mult;
> +	u32			shift;
>  	u32			clock_was_set_seq;
>  	u8			cs_was_changed_seq;
>  	u8			valid;
> @@ -366,6 +370,19 @@ extern int get_device_system_crosststamp(
>   */
>  extern void ktime_get_snapshot_id(clockid_t clock_id, struct system_time_snapshot *systime_snapshot);
>  
> +/* Recover the frequency of the monotonic clocksource from its cycle-to-ns

This is not networking code. Use proper comments and not this network
abomination.

> + * factors, as returned in struct system_time_snapshot.  Returns 0 if it
> + * cannot be determined.
> + */
> +static inline u64 ktime_get_system_counter_freq_hz(u32 mult, u32 shift)
> +{
> +	if (!mult)
> +		return 0;
> +
> +	/* ns = cycles * mult >> shift  =>  freq = NSEC_PER_SEC * 2^shift / mult */
> +	return ((u64)NSEC_PER_SEC << shift) / mult;

That fails the link on 32bit machines.

But that aside. Why do you need this approximation to begin with?

A snapshot is consistent in itself and the only interesting piece of
information is the ratio between the snapshotted clocks.

Thanks,

        tglx


