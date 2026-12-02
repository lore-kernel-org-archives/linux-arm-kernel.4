Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4957D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 17:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ht9Tjuob;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=k8buvFrt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nlbRbNt73ukcS2aBfn0xu4L3eqQRRn5XiDrfzRjFWnc=; b=ht9Tjuobx4o2pF
	jbJXSXNBmWCm6tVI1OrzdS9YWk7iSvY6M6eU9tqenTcvW+VeZxKoSxupfvj+G9cKa4p6E1TTEzIOZ
	H2wP+VWjIRiSinrjMPuPqgpfLwH3LztI3QWCbpA/qP0Ys9NP5IzI84Kun/DcrCsUYI7ohaKqmGw3V
	UiHha7wRm2alZTeRrJz/o/Gc2Gncu6MInl/ereUeOSAZR0IaMAvTpLoPBIIC/qMPbPfET/w69VAh6
	6m7hNi6TqQMs6teH3GKXA/c5u78qNaMeTS04VZ6xXN8/b7q77ESyVIjBXuXU1USgbZW4+kxtIDJXp
	XMjXoxc8rToiwwqa953A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnu9-0000000CKcI-2aDH;
	Wed, 02 Dec 2026 17:14:08 +0000
Received: from smtprelay0016.hostedemail.com ([216.40.44.16] helo=relay.hostedemail.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnu5-0000000CKas-40Yv;
	Wed, 02 Dec 2026 17:14:03 +0000
Received: from omf02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8FCFB1603E1;
	Wed,  2 Dec 2026 17:13:57 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf02.hostedemail.com (Postfix) with ESMTPA id 7976B8000E;
	Wed,  2 Dec 2026 17:13:51 +0000 (UTC)
Date: Wed, 2 Dec 2026 12:13:50 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Song Liu <song@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
 bpf@vger.kernel.org, mhiramat@kernel.org, mark.rutland@arm.com,
 tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org,
 catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org,
 palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org,
 kernel-team@meta.com
Subject: Re: [PATCH v3 01/22] x86/paravirt: Mark native pv_ops helpers
 notrace
Message-ID: <20261202121350.181fb9fa@gandalf.local.home>
In-Reply-To: <20261202135512.GB677025@noisy.programming.kicks-ass.net>
References: <20261201042201.3199928-1-song@kernel.org>
	<20261201042201.3199928-2-song@kernel.org>
	<20261201074353.GB2883950@noisy.programming.kicks-ass.net>
	<20261201093642.57ab2300@gandalf.local.home>
	<20261202135512.GB677025@noisy.programming.kicks-ass.net>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout06
X-Rspamd-Queue-Id: 7976B8000E
X-Stat-Signature: twtc5psgs3yd3kbifntrm4qkzznnwkom
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+3yOBWEa57VQYWLOV+zBddGblcPyz4m7I=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=nlbRbNt73ukcS2aBfn0xu4L3eqQRRn5XiDrfzRjFWnc=; b=k8buvFrtvcZV+zW8nTqMPIIFQ0QomQTMHbhfwBuwNp+wrsOph/ZIQ7zWjlaE9OkiNaGoaHCtkpLoBhR8JRWqP9X9urspwElZrNGQLidRv9qZBUpfphSLm1OO0aPtROj0BbqxquwgWivuOy0nht6npQka+nUZo+kCACHtWBpyK6Y=
X-HE-Tag: 1796231631-260872
X-HE-Meta: U2FsdGVkX19BwEIfoWGr5SZACle1g/dXkA5MbhOxeP5F3b0V1b4ahFPaktPoQjTrNGDiwmY0h43FrxHP005esUWKzlw1SR2R6D1YhtqdqN8/cM6OMKqFrKnN4TrN429h0yE8m+vzQv0N1c6LnpwDV1H8aHaVhr4HlPxQla35hRP/2NiiETMai4BABvLuectMssi3WGnmAyWTtmEcVXK9KevkGDqB6vWVFISv9PycBioFObReWf3NhVdRq7T7glBqXigTcbC36GqdkDD4GBx9MUeIl1x7es4xqgqSMRE3qN/yeSRL28jvqyi5nLDBPJux0syLv1bFNVzng7ERLz2yRJnNieKHXq9oNyFD62HGOCy2POIU6yE8jsmXR6N0VKFj
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_091402_075052_224E5BEC 
X-CRM114-Status: GOOD (  11.67  )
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
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 14:55:12 +0100
Peter Zijlstra <peterz@infradead.org> wrote:

> noinstr is validated by objtool. Nothing tells me if notrace is correct
> or not.
> 
> This patch adds a gazillion non-obvious notrace annotations that *will*
> get lost/broken/etc. as code changes.
> 
> There is no correctness guarantee anywhere near here.

So basically we need something that makes notrace similar to noinstr that a
static analyzer can check to makes sure something that is marked as
__always_inline doesn't contain something that can be traced.

-- Steve

