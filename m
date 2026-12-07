Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B5A606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 09:32:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w91LCjME;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lM3XaqUs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FxuK05PLRbwy7sNPEJGHahSJXm3txp/yBgs41EN6uSo=; b=w91LCjMETewLiiq7W0Slon+QPP
	WOJnOE9XEL+b8S/NkcAWBPP9FZAg/39rJXPjm6CMPOHFXghJqVw5Qz7aQaj6NcY+t/L+dWQZ7LFV8
	xavLpsqLUux+79sI0DXrcfAWrAkE074vX5jFdL/R9EtzLZEJYu1Dt411L1f1ZmeBSqM1+UwNmjUBX
	nLRQZ+Sp89sLe0idBoauV+SV7pxp2iMho8VnVJn46If4eudkJtBfGBei+HYbpco8ZSFY6/PExsW+0
	FCBRphgBzta4I3eytpf42wFZkrtThyfGS3+kj4AWxKlEDREz1kE7p3liFC0DbR4mz6TWebsSZ6iiC
	HYVxOOhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaV4a-000000056NS-2Fir;
	Mon, 07 Dec 2026 09:31:52 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaV4Y-000000056N7-2ETa
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 09:31:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 01959411A1;
	Mon,  7 Dec 2026 09:31:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F0F01F00A10;
	Mon,  7 Dec 2026 09:31:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635909;
	bh=FxuK05PLRbwy7sNPEJGHahSJXm3txp/yBgs41EN6uSo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lM3XaqUsliRCi0WOqDU9EXXJQN0aUtdiSgGnFSrWqCaYHBFRmYi3yTa0Z3U9BQWUy
	 9DKIZ3wpOYqu/i32KcHoHjuMKXfEkBug7kerOdzWAHlJTFNfAA1MCZf5SHb1aDLP3Q
	 e9Hl+PPVE6HoVC7PUENzmorQP0t0wnjT/Kc4fj8lv5b5GYH7OLb/RqF+fYVex0P/4h
	 dvOejma7fAf15UDp2ddbtalzurl9H7zjIfFmJU/EfWBiNVKfJDgoZ6k7svZXYDcSH9
	 DmacMhvwKdeSDJQa6Sqz+6rgh9UuHOiCTKi2bK/OGD4fX3mwzBavFGafuOTgLlWdcW
	 F4RxAbtYXSpCg==
Date: Mon, 7 Dec 2026 09:31:45 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Wake Liu <wakel@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Pierre Gondois <pierre.gondois@arm.com>,
	Jonathan Cameron <Jonathan.Cameron@huawei.com>,
	Hanjun Guo <guohanjun@huawei.com>,
	linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arch_topology: Always call cpu_smt_set_num_threads() at
 init
Message-ID: <20261207-opalescent-porcupine-of-pluck-3cfa1c@sudeepholla>
References: <20261205133717.1004788-1-wakel@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205133717.1004788-1-wakel@google.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 01:37:17PM +0000, Wake Liu wrote:
> Currently cpu_smt_set_num_threads() is only called at the end of
> parse_socket() and parse_acpi_topology(). Several initialization paths
> in init_cpu_topology() return without ever calling it, including DT
> systems without a /cpus or /cpus/cpu-map node (such as arm64 virtual
> machines without a DT topology map), early error returns in
> parse_socket() when parse_cluster() fails on a socket node, early error
> returns in parse_acpi_topology() when PPTT is absent or invalid, and
> systems with neither ACPI nor a populated DT.
> 
> In addition, if parse_dt_topology() fails after parse_socket() succeeds
> (for example, when a possible CPU has package_id < 0),
> init_cpu_topology() discards the topology via reset_cpu_topology() but
> leaves SMT control enabled with the discarded max_smt_thread_num.
> 
> When cpu_smt_set_num_threads() is never called on an architecture that
> selects CONFIG_HOTPLUG_SMT (such as arm64), kernel/cpu.c leaves
> cpu_smt_control as CPU_SMT_ENABLED, cpu_smt_max_threads as 0, and
> cpu_smt_num_threads as UINT_MAX. Reading
> /sys/devices/system/cpu/smt/control then hits control_show() and prints
> "-1" instead of "notsupported", violating the sysfs ABI and failing LTP
> sys_cpu_smt01.
> 
> Have parse_acpi_topology() update the file-scope max_smt_thread_num
> instead of a shadowed local variable, reset max_smt_thread_num to 1
> alongside reset_cpu_topology() on any topology parsing error, and call
> cpu_smt_set_num_threads() unconditionally once in init_cpu_topology().
>

I have a series of fixes that addressed a set of issues reported by
sashiko [1]. Let me know they address the issue you are trying to here.

-- 
Regards,
Sudeep

[1] https://lore.kernel.org/all/20261111100331.2945297-1-sudeep.holla@kernel.org

