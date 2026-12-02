Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC35606A331
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p/xe9Awv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uPd4C8Ej
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s52JY8noihu9kLg+s4+TJDVZoCTse9gc/JkSA5S0/2Q=; b=p/xe9Awv5AskJ9
	MviGKXN5XdQDvdhm5adIX8+9DkDJNQq0O6rHWO5+F2YwPggTRylasDBFiKqnu3fzfDtaoua4N7oIP
	NofqBQPJmSeAnNbkKPnEGa4L29y/lJq++8Y/Gb98LaXHBr8h8xlg50YVvjeHSoJfXHr3rjdPqbKai
	MgVvOGCJTOcB4q6xqLUjOq4CJM4PDxWVI0u3HteFYetuZYYyj5b77UXI4GdwoVCl+mm48WeMoPkZr
	ydy70/X+7JZ2mYiBi9sk7VByr4e7pQPD+/nPrP2vuuWKek6RUlqAfQnL3Rbh9vf8tJLpiu6xcYWpG
	927A6wpCLrdHN+yfv8Nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhUd-0000000B966-1Mw6;
	Wed, 02 Dec 2026 10:23:19 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhUZ-0000000B95T-1f9z
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:23:17 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so8590856f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:23:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796206993; cv=none;
        d=google.com; s=arc-20260327;
        b=EMMEE5tJw612ERnmmlaSLttwrRiIob4lkmVCL3dYcMThaSoXJAyN8bNUFD/Z5uagtW
         urH5LQ4jUIxByspjHL38r1cJ+fTnCRFAGqjXvXi28hQwPegQ4ub+eojqJZDIkBZ3iniX
         Y7e12XFqGDgKYa7Km57snENEPUzUFCCirZHukXRyYwHpilt61DKhnBDWZegBKvlliVse
         kQOR0+7cFSL6Epaiop2vRUiutTA73r5Zl307Nwq7lbfO9DiGnDMlAaQXYvtf6JlkS9ge
         asNVyFX+O6RwmxT6eYo96FDxLiug/R8JkPpq6jF+kTgP0AY4IuZ8WrEbopdz8e4RGSmQ
         c7AQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s52JY8noihu9kLg+s4+TJDVZoCTse9gc/JkSA5S0/2Q=;
        fh=Fs4iI31hJuPZHYm7KWIzNLYECeQ8J9Nn1Hgs+FLiiPg=;
        b=VRVDI5vEieqIzkYgi8GfDm8BKEeL5W/ju1vY8RF5zgr/QVofvlI30bBtA8RiegFME2
         DwNg67YyzFMzJTEwysceDC67P0+8hBa+vSz0gPJ55kQVcXPTirAYBcAkvPxsS0ZjAen8
         Z//2Rt/7IMJtnLAd3A5BVC/qd/ZsNbjKSW0x5e4pwqdCAfbNn613YJDk7F93u8qQLOfb
         tfZIDrKjmfruIVEw7ctt5PgmbhZlvivYzX42a/ZY7bOGz00HUqu5M9l+lByll6YXv/sa
         3ag2UKh+icPmYubipXej2NRkP/dP2A9tIVh+5Y2XwpaMfYBLL+eEbWEXyS7Lh8M77QZo
         zc5Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206993; x=1796811793; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s52JY8noihu9kLg+s4+TJDVZoCTse9gc/JkSA5S0/2Q=;
        b=uPd4C8EjrGOjalm2bWFBB3AMPp6AZ0eOk8ioE/FMtbSmOd+SmeotKCH9mpy3BhmvbR
         TagPj1Tsf71Kl6M9Rb8sq/3KhlvzUALEClnL7pNQLFCmJsJZO4U9p1asKaMhepWUYUws
         ZfbXcP2v/2MrZwmkneiq9UjPFHGMJEagNMrBS3O7bN1kkg5SkAsyH2PKNKjZwN1bbCaq
         itw87ClFuu1Vr1zGx7ObTTmzGDi16+XpOJ4c0D7RDFRkHLaxkInz7VjykkO0ov/kqUC4
         V9fsx8rBuoZMIxKc8cF4b3Vw4cUfGZfY4hM5qHjkIh9Qkg9dJlYfpA2fJNvcYqQDsAlC
         O6sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206993; x=1796811793;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s52JY8noihu9kLg+s4+TJDVZoCTse9gc/JkSA5S0/2Q=;
        b=bK1g3bemdCUD5GPg0owQi+h8L/GnEpQeBZmF2+V62oyrWqsbRyGmptI1/JNDqp6KS5
         64+f4fNtWrevnccizqHwT0Nh/SLZGKXCqYyYscmIz4VWjTnesRvLC6+bZtWt0eE+iwLT
         KDtB3tLD7BeOzXIlSwugaADnAz8reu9znNWy7u1cOmcFnGLEe/gBwoQv3ZJffAZ86E6B
         NBLnTeLLrVbbvAT8lSuDMoimRmAP9BIih8kc1YA69tBkrEwC4R4a3V6mmyD3rl7EpZJK
         6sQH4VM57YNQT2WSzboRrlxUMfCiIqsm/+e0UmaaSkyC7e2Py0+NVvzsw+wo2Z6GIqqo
         /G4A==
X-Forwarded-Encrypted: i=1; AL+hErFV8M/Sd8w0B0TwFAQXjrnf0gV32OOPkPyulyu9OiKcjPwY45et5CYtzZr1UfI5xzJ0zTRuOWm0IZkcfAaapAnW@lists.infradead.org
X-Gm-Message-State: APuU4Z89ODdv8+k7+Vo1Lh3xV8IcUHRZX9/daW4uajufBmjsdDL1aALw
	cboyGBb9aDJGqDAHPX3H5FkwoH21zDI4saDeTXmCdH0uEae1XAOVfKPBrJwr5GI0WjL8PAOe1w+
	8GMTCEUK4RQJ4LGpSLQ/a9SI4gqat8q8=
X-Gm-Gg: AZFdTZfC6Su3FIiBFK13ZAx1on9oWRL2tKx/K85FM+9v5vcp7GH+xz+JWqDSmyfP6Mh
	5NJY6fdrmErBqwMUU10R3oBtqUFGeOpF2TeDNoNVsqaJc2qHDMVIAWT3zwGm6Mgj0kvRAxJ4MjZ
	1iAwV3XALhtHEN6uJX88mjkFYNAYg7TYdCxOFw+ICo6fH9TqYZmBNQReQMeDoxmI9yL/8mnsAuO
	mBvG1f9lmyPi7itoD8+F1Ey6WXCXzo2qu2Dtm8V0BauZ9eApgvfUqwFBUHcJx8pNIweNaWuZ73B
	qgqtMM7ODsUcd5rI8Cyb9A3JlEkpHlRwkS1VJ2SM/3YZ/n3P5I5AhFa+E8/FQskHMNVwIXIk6Aj
	o99HYgzm4cMkMjQtcWb9quqrlTDKaEVaS6wAQ2KES5RaByJ1QPGvZTpOaz+0=
X-Received: by 2002:a05:6000:41cb:b0:4ba:a47a:f21d with SMTP id
 ffacd0b85a97d-4baa47af4fbmr44278669f8f.1.1796206993464; Wed, 02 Dec 2026
 02:23:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261107134953.748622-1-jiangwenxiaomi@gmail.com>
 <20261107134953.748622-10-jiangwenxiaomi@gmail.com> <949c3260-6740-4dfd-9ab7-b50c3f471497@kernel.org>
 <CAHKocdEU6x7UKuQ7aSLLyFWAc=M65uDGYextPuRHwKYfk+VbyQ@mail.gmail.com>
 <cc385674-f679-44ff-9ade-de6f4d8094b5@kernel.org> <CAGsJ_4wuVMASQ=Ns2tsCj4O_Nq487+-MqV7b6AgEyxmxsUM9RA@mail.gmail.com>
In-Reply-To: <CAGsJ_4wuVMASQ=Ns2tsCj4O_Nq487+-MqV7b6AgEyxmxsUM9RA@mail.gmail.com>
From: Wen Jiang <jiangwenxiaomi@gmail.com>
Date: Wed, 2 Dec 2026 18:23:00 +0800
X-Gm-Features: Aa3M54oW9ETZHWU6G3O0A4CA_DDAT14kK5WNIroS5nztAcEj5RKT11Pahwhv7HQ
Message-ID: <CAHKocdEXb+UfSi7r+HAy+PJa+8ApmFjkK4f8f9Dh9fhYssiE4Q@mail.gmail.com>
Subject: Re: [PATCH v12 09/10] mm/vmalloc: map contiguous pages in batches for
 vmap() if possible
To: Barry Song <baohua@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, akpm@linux-foundation.org, catalin.marinas@arm.com, 
	will@kernel.org, urezki@gmail.com, linux-mm@kvack.org, dev.jain@arm.com, 
	ryan.roberts@arm.com, anshuman.khandual@arm.com, rppt@kernel.org, 
	leo.yan@arm.com, xueyuan.chen21@gmail.com, chleroy@kernel.org, 
	maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, ajd@linux.ibm.com, 
	jiangwen6@xiaomi.com, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_022315_631720_FFC395FD 
X-CRM114-Status: GOOD (  17.72  )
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 at 17:45, Barry Song <baohua@kernel.org> wrote:
>
> On Wed, Dec 2, 2026 at 5:36=E2=80=AFPM David Hildenbrand (Arm) <david@ker=
nel.org> wrote:
> [...]
>
> > >
> > > Hi David,
> > >
> > > Thanks, the analysis is right. This patch sets VM_UNINITIALIZED on th=
e
> > > area until the mapping is complete, so show_busy_info() skips it the
> > > same way vread_iter() does, and clear_vm_uninitialized_flag() orders
> > > the stores to area->pages and area->nr_pages before the flag is
> > > cleared. So this race is covered as well.
> >
> > Is this patch already upstream or could we still add Fixes and decide o=
n stable?
>
> It's still in mm-new/mm-unstable, so I think it's perfectly fine to
> add a Fixes tag?

Yes, the tag would be

Fixes: b944afc9d64d ("mm: add a VM_MAP_PUT_PAGES flag for vmap")

David, do you think it should also have Cc: stable?

Thanks,
Wen

