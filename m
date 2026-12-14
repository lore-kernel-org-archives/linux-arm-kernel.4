Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC28C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x9GmMX7c;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=InW4ptYv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:References:In-Reply-To:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W7WXWbRndTnmCSgm1vf1pnCAevfHLMCIj8U8F/mG/ec=; b=x9GmMX7cstdU1u/AH/+L95Q3+p
	J04NxMWbEE0QMo9Z2h+53V3CGYeKpwqv3LTGudBwIDbv2zLJ1EYON8CVh3VSD5eQHtHJwXbYuv1VF
	xvPFGlYN7B7F46KI/P70UmGMl1IuGl5n9J9xOaefMYtcETATojbgz/cYp4N1Novd5FjGc7HdQV//4
	3E3nfUwklUq0oN1rxaD3iiLT/cZmn38LuiJv5I60eF9YY86+7RxGaARzNs29QF+E0gpnxiTcQzhqu
	2mda41zXbGQcZMosWRIyqg4sJLChGzNKmOfSVTAi+jhMc1S2+jMCCgmCeft8fYsimb5bNWMJzL4li
	XqLbQslA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0MK-00000006Pk5-3EPk;
	Mon, 14 Dec 2026 07:20:32 +0000
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0MH-00000006PjZ-2LAR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:20:30 +0000
Received: by mail-yx1-xb12b.google.com with SMTP id 956f58d0204a3-67db3a48dc6so2707098d50.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 23:20:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797232827; cv=none;
        d=google.com; s=arc-20260327;
        b=L6SExggo+mgMh8MnKJBZi1oIIt/Z7qiBSreU7wJnu5XT6CQLi6WHzPapkcodhYOqXQ
         eEhKliWio0s+MmFyIcH6h68FsQIWm00Zt8dKQslYuT0it4SdXgGwVXjpek8sefdQ2Bw7
         cgyyQBFCvVC7p2OgjPr0mLiuBK21xGIZxh5PWin0V7J9oNGt80lkzgW+lUDXsG++osNO
         Xu6iSgOUUW0Fg/4iEXOt9NKIa5I9UlvUwSZ+WUOwyGsGEJ0xpZXyNS4eoZXqvuWfmU9z
         SmyHNKCKDl9gRuieRB0/p/zOe4feH+5vZGtkWjsGx+uHE6AtmNorEj99+6rYfwB64WHc
         JVhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=W7WXWbRndTnmCSgm1vf1pnCAevfHLMCIj8U8F/mG/ec=;
        fh=KEflUnazpS6ppPmiETPOcxemReBCBGOewsTfMYvqpMg=;
        b=WrCSsGid6QBWyZZ4M90CHJpyiBX68leqkGyYBW71cDgfKRFIkJiz2LVaY8mv0QPAi3
         l88vhC6WmYgxUOx5U7N1oT8QC1Jxb7wTgG1IveQuYLWz/a6TVzbZ2UC1aI3Gdp8H08ct
         JpEbsgusnf4t7kW3xRysXwdqfB2V8CgWvkUSPVBOskG3axNuEEE14JDvuAP1CJj2CPVk
         9nlo/W+LlYreDIOCU0HkJg0Sw3FIG3AZMChaPUgr/HmZ5DYrpWruUwkBBToEMNgmxfLx
         6mGHkoPG05HLhzyRo5vv6T9qRqLk9B8y1EcngXgF8DmwBL2H5m5PnwL/4JHab9roji5v
         V9nw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797232827; x=1797837627; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W7WXWbRndTnmCSgm1vf1pnCAevfHLMCIj8U8F/mG/ec=;
        b=InW4ptYvPh6PWPuqyJQLCjAdSX5s2B+TqNCEHOPXkFpCdPrvgsV81D1k2NJDPEgkJL
         RsMaWKuI852PDEVQ1/ZCWvwqiTCP1xYD98uPX2CgA9X/DHAgrVjV28JtzXFhhP38aH8n
         yHxn5Pv/NF8Tl/iZcSJjEJoF/HYSyjPGjVILpdpaY6PaBBdI/iIEkIandqvSsOXUJ0lq
         X/zuvfJE53StR/qyciP/j/+QxGVc+68Mul+YKdw898ytutLOOf8g5M5MoI/0Cmzu27oi
         4b3U0WQfoE6Poav7apHWOaOlbwZjS40jlnakPLsIH1XKgYckyf7R36ZJKnX3Ofc3lfEj
         0beg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232827; x=1797837627;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W7WXWbRndTnmCSgm1vf1pnCAevfHLMCIj8U8F/mG/ec=;
        b=PlIrSFmAAs+qvSl42e+eefXHiCSBo3pwy3Vcmv/CXaGCxMgc6T2jOG8MJMUcd+7nJx
         610uCoNnf0Rq27ssCMnLnGa7CQ07aoPlK/pfU7PDzulN82yyERr0e43hJdMzNaokzULu
         93OhyaMZOsJYuaXOjgR6WsqfCbXjNd5OIGh9BGDF5M/qFAG/SEoCl9so41OE8XDDZ2Ni
         NwCPrx6W4+aHRBULbOn3sdrPh67krU48lQzy8p5QKXQMY2tRwWZe/vuo4CNRmyqvGduE
         vIKn+CIesOPTj8CY1YGVmW34bs4hb9sB4C233klMCO873g0w4HfIJw6laLx8NqsCrEfI
         d8jQ==
X-Forwarded-Encrypted: i=1; AL+hErHdToYEkf32Gr9vpYDPo5myzsFoKbBnuRuPXJK14Sm3UoZOtkWXPsNu0ezaY4Pnpxjob7GjONOvVLwb99DOCL1B@lists.infradead.org
X-Gm-Message-State: AB4q+uGAGqCRv5KcKjiO61O875m3G++p1sQvqDpQJZxHZJcnMNGHKh9+
	NtECAexthtnkTdbIaCL/2CNk8aed7NbHN+VLqLYOt62vZrWbVXeHKVrLLoE62Ckfcj0MmOlo9Li
	Kc8opHy9nWqwZoGOubSx9O8Dpt0It1GPT07kXTyct
X-Gm-Gg: AZFdTZdnh4+QKTMXbQXOCuLwMRVLyuZ/xy+Yjf4Cwcxh9Pr1VtIj0IFlViOq4LyrTni
	30D2GvGgVToeNrtfgkeMhQHt3UvogWGR+WfFbcbAcjNsGOTR1hOxxvvVAOde6wLZQ9cbb9F92t3
	kYoQhZvTKoUwJHtkEEXHlzQXMl9/kptJrs7Hwvla5xbnhcG051wVaXeYKMIM9ObtrvjIt4NxCo5
	yBcSyUGVn6BXst5goPjjywBfMH1C6pdhqJcRn6k9/WPyIcpu448BtA1mcL4qREDk16dnMP0Fl6E
	KtDA2EzwzZR0rYoOMk3Lf7VgJ83KScXaDoflNur4jqw2aQlkDBmuuUA3kdyc85HJkKMCZFEnNzF
	hZg/ukYUGjbx/R4MF+tGnFEQBRQLSk00ZT061/VZ6/QoVIxzTLJcdEbS1/LsxuL1wCA1w+V8QJv
	EnhpC+WekI7JaaCIlE4HVe8ukzMftl2ouLGpEQmmCBR3+9a7t8t3fsLgGVpIHwnGtV819+EFotj
	7Ozw7XqDxpO3LEJ+XMXZSmdOE4qrLz3XyZ4KpU=
X-Received: by 2002:a05:690e:4806:b0:67d:a750:ef7b with SMTP id
 956f58d0204a3-68067e21da6mr783967d50.132.1797232826797; Sun, 13 Dec 2026
 23:20:26 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 01:20:25 -0600
In-Reply-To: <20261207-opalescent-porcupine-of-pluck-3cfa1c@sudeepholla>
References: <20261205133717.1004788-1-wakel@google.com> <20261207-opalescent-porcupine-of-pluck-3cfa1c@sudeepholla>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Wake Liu <wakel@google.com>
Date: Mon, 14 Dec 2026 01:20:25 -0600
X-Gm-Features: Aa3M54o_n72Mt7wwHvVo0lVvsBRJKOgozlkMHOljeQUxKKj5sl1v5EX5aenBDC4
Message-ID: <CAOcRiAFpLF9Y=OQTPJeDWJTnv6vMjccu8y_LAMvZojiNs3-cSA@mail.gmail.com>
Subject: Re: [PATCH] arch_topology: Always call cpu_smt_set_num_threads() at init
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Yicong Yang <yangyicong@hisilicon.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Pierre Gondois <pierre.gondois@arm.com>, 
	Jonathan Cameron <Jonathan.Cameron@huawei.com>, Hanjun Guo <guohanjun@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_232029_611188_0E1971EE 
X-CRM114-Status: GOOD (  10.81  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sudeep,

On Mon, Dec 07, 2026 at 09:31:45AM +0000, Sudeep Holla wrote:
> I have a series of fixes that addressed a set of issues reported by
> sashiko [1]. Let me know they address the issue you are trying to here.
>
> [1] https://lore.kernel.org/all/20261111100331.2945297-1-sudeep.holla@kernel.org

Thanks for the pointer! Yes, your v4 series (specifically patch 3/4,
"arch_topology: Reset SMT state when topology is unavailable") addresses
the exact issue we hit on arm64 VMs without a DT cpu-map node, and your
series also cleans up the ACPI XArray leak and raw_capacity error path.
Please drop my patch in favor of yours.

One note on urgency: I saw your follow-up asking Greg to queue this for
v7.5. Since this is hitting a real userspace sysfs ABI regression
(/sys/devices/system/cpu/smt/control returning "-1" instead of
"notsupported" and failing LTP sys_cpu_smt01), would it make sense to
queue the series for v7.4 fixes (and stable, given the Fixes tags)
instead of waiting for v7.5?

One minor edge case I noticed while comparing: in init_cpu_topology(),
if both acpi_disabled is true and !of_have_populated_dt(),
parse_acpi_topology() returns 0 and parse_dt_topology() is skipped, so
cpu_smt_set_num_threads() would still not be called. That is unlikely on
real platforms and definitely shouldn't hold up v4, just mentioning it
in case you think it's worth a follow-up.

Thanks,
Wake

