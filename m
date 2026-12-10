Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD3C606A339
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J/ntpgQN;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KqypTjrY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xV61ugOtqrs2sETfmrQO/W6IL3Ec4/WctUoNzQ0Rsyk=; b=J/ntpgQN9w3kkl
	Adh5yG5IA+ygdSowrW/Z9E6xC3/N4bKzD9uWsBGiiP35v/w2GZmrUxcr63ssP/wYk4Ufn89SbVbLJ
	CWqkdabpI0dMBgpFP0qDk+DmLE5DtlrADKCQF1eFG5evxYCq7RoGC91rmWuZJs/MqAU3tKJhN6DYJ
	ndaxFKyyDWNXtdPoyP3loYmFPnpLFlxArMqJtOE4FWYtemS6jzR+lhmW9ndY7DQreEOr0VNIeXo84
	yfDTz7SjEdQ3PSQR4h+bfxtXR8Keb6tqXPP3TNDuPDzh9sZGLtwGLvu1FQqpggU9p02dtC07snXVH
	s4U7AaiQk0sK3xsiTk9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdvR-0000000FCS4-2F4x;
	Thu, 10 Dec 2026 13:11:09 +0000
Received: from out-36.mta1.migadu.com ([2001:41d0:203:375::24] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdvN-0000000FCQ1-39qC
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:11:08 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=SZrN+sGT+mDO2/Dxm4K/GYwNJq8fIpWpwkVK/Zp6dKs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796908263; v=1; x=1797513063;
 b=KqypTjrYdSmwsRCZN1YJJCgH/iOANY5AWuV9GKXnZYVUItNVfIU93MbjY3UnIqBB/7yxjkub
 M4XJiKZWWcRSql6EpjEMjRiP1w321rGxzidWF5TZNXukgbOx0OdjBKblpZlXFsx9+t2cTtTBUvO
 Ig0tVSlVYB8EHljJOr3iIljU=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id ad28f2cf6ae34746;
	Thu, 10 Dec 2026 13:11:02 +0000
X-Mizu-Trace-ID: ad28f2cf6ae34746
X-Migadu-Flow: FLOW_OUT
Message-ID: <96815dd4-0825-4d0f-a737-e1cee717e0d7@linux.dev>
Date: Thu, 10 Dec 2026 13:10:59 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC net-next 1/3] ptp: add shared-memory mmap for physical PHC
To: Zxyan Zhu <zxyan0222@gmail.com>,
 Richard Cochran <richardcochran@gmail.com>, Thomas Gleixner
 <tglx@kernel.org>, John Stultz <jstultz@google.com>,
 Jonathan Corbet <corbet@lwn.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Russell King <rmk+kernel@armlinux.org.uk>,
 Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
 Huacai Chen <chenhuacai@kernel.org>
References: <20261210123421.2340826-1-zxyan0222@gmail.com>
 <20261210123421.2340826-2-zxyan0222@gmail.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261210123421.2340826-2-zxyan0222@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_051106_014480_54A1C1F5 
X-CRM114-Status: GOOD (  10.07  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 12:34, Zxyan Zhu wrote:

[...]

> +static void ptp_mmap_refresh(struct ptp_mmap *m)
> +{
> +	struct system_device_crosststamp xtstamp = { };
> +	struct phc_mmap_abi *abi = m->abi;
> +	struct timespec64 ts;
> +	u32 seq;
> +	int ret;
> +
> +	if (!abi || !m->ptp->info->getcrosststamp)
> +		return;
> +
> +	ret = m->ptp->info->getcrosststamp(m->ptp->info, &xtstamp);
> +	if (ret) {
> +		WRITE_ONCE(abi->clock_status, PHC_MMAP_STATUS_UNKNOWN);
> +		return;
> +	}
> +
> +	ts = ktime_to_timespec64(xtstamp.device);
> +
> +	/* seqlock write: even -> odd (update in progress) -> even */
> +	seq = le32_to_cpu(READ_ONCE(abi->seq_count)) + 1;

there is seqlock_t backed by any locking primitive, TAL on it

> +	WRITE_ONCE(abi->seq_count, cpu_to_le32(seq));
> +	smp_wmb();	/* publish seq_count before the data below */
> +
> +	WRITE_ONCE(abi->counter_value, cpu_to_le64(xtstamp.sys_counter.cycles));
> +	WRITE_ONCE(abi->time_sec, cpu_to_le64(ts.tv_sec));
> +	WRITE_ONCE(abi->time_frac_sec,
> +		   cpu_to_le64(mul_u64_u64_div_u64(ts.tv_nsec, 1ULL << 63,
> +						   NSEC_PER_SEC) << 1));
> +	WRITE_ONCE(abi->clock_status, PHC_MMAP_STATUS_SYNCHRONIZED);
> +	smp_wmb();	/* publish the data before clearing seq_count */
> +	WRITE_ONCE(abi->seq_count, cpu_to_le32(seq + 1));
> +}
> +
> +static enum hrtimer_restart ptp_mmap_tick(struct hrtimer *t)
> +{
> +	struct ptp_mmap *m = container_of(t, struct ptp_mmap, timer);
> +
> +	ptp_mmap_refresh(m);
> +	hrtimer_forward_now(t, ms_to_ktime(ptp_mmap_period_ms));
> +
> +	return HRTIMER_RESTART;
> +}
> +

