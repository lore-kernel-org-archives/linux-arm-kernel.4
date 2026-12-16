Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7592606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 22:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iOByGABw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVrCXWbF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:
	Content-Transfer-Encoding:Mime-Version:Subject:From:To:Cc:Message-Id:Date:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VJoSpP7rky4Llvl88jkEAtbPAGIgA3fqtFgrnGABNgc=; b=iOByGABwjIhXRS
	21+SohSreFPYaLXS2G/seh/3wiZXglhPz+2ezNea9fv3ATrUUHp45FI0fvCghFMbjoSoQclJnWGGd
	MvREEaB3+pdSlJkF4l++unf1W7x9vWcXAImSCzEPvZbESwyPC3/tYLkTyK/e+QIK8md6UPQmTxT8D
	iiJcFHQZdx1WEIwf5IOkh7/RBq5+WqHtYGcXZR+1/80CkWny/duhOqX3IlpzbpTwmjQy2IkcECj0q
	YLO4m6eR9ur8GdlwFswJXJSEKTPeXBvmqVMbKPNYlVKF0F2ZTEtu8HVxUr4Rip7+shOa6flv1X8x1
	QkCQ2zbcKr2T02ngpWlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdxhx-0000000FJJm-36Xg;
	Wed, 16 Dec 2026 22:42:49 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdxhw-0000000FJJd-210h
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 22:42:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7C36860DA8;
	Wed, 16 Dec 2026 22:42:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AE6F1F00936;
	Wed, 16 Dec 2026 22:42:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797460967;
	bh=VJoSpP7rky4Llvl88jkEAtbPAGIgA3fqtFgrnGABNgc=;
	h=Date:Cc:To:From:Subject:References:In-Reply-To;
	b=JVrCXWbFJG9L+XbJ1D1xMpcCYoHo8DxhUHE93QlDEhD5N7cRsId13Vv9tB1njms2f
	 MtiKfYvis0m7ZjaFCuqJe0OVYJs2kigPwvU2yFW2LN/RxbSClEVnuUNgQdgTXI470j
	 1+/r2whsZSDE3WAc2mnH4qGUrka9JgpdBMlGwxZ687BbcGkivLO1EWI432pqeuh2qJ
	 pD3P/Cy/5dNo9OlC4/+sPWA3PkxZLK9647ASPYgPl3BZ5pikcMmoNySrIdDERTRIlG
	 Gk6A/KKaOaEuF+qPa9Ez+XBIOOhnxHCpdzyXkirq2pcY2xjXaRGb/vdJ1E1kCum18F
	 sAFvoK+ZpaHNQ==
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 23:42:43 +0100
Message-Id: <DNMIQF7HZ6IJ.2VVVDCVPCXM5@kernel.org>
Cc: "Johan Hovold" <johan@kernel.org>, "Saravana Kannan"
 <saravanak@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, <driver-core@lists.linux.dev>,
 "Geert Uytterhoeven" <geert@kernel.org>, "Brian Masney"
 <bmasney@redhat.com>, <linux-pm@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
To: "Ulf Hansson" <ulf.hansson@oss.qualcomm.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH 0/2] driver core: Fix a couple of bugs for sync_state
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
References: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
 <CAPx+jO8w4cBoG8Unu4fBZi-HZ14t+2gD1PpWc2hbP0yX5pjqmw@mail.gmail.com>
In-Reply-To: <CAPx+jO8w4cBoG8Unu4fBZi-HZ14t+2gD1PpWc2hbP0yX5pjqmw@mail.gmail.com>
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 16, 2026 at 4:31 PM CET, Ulf Hansson wrote:
> On Wed, Dec 9, 2026 at 2:25=E2=80=AFPM Ulf Hansson <ulf.hansson@oss.qualc=
omm.com> wrote:
>> Ulf Hansson (2):
>>   driver core: Fix race between sync_list flush and driver cleanup

I think this patch intermediately introduces a potential UAF in
device_links_driver_cleanup() because it introduces a path that can reach t=
he
dangling entry fixed by the subsequent patch below, which seems a bit
unfortunate.

>>   driver core: Fix use-after-free for devs in the deferred_sync list

That said, it appears to me that simply flipping the order of the two patch=
es
does the trick.

In fact, this seems even cleaner since we now introduce the helper straight=
 away
and simply reuse it in the subsequent patch.

> Danilo, would it be possible to pick this for v7.5? There is no need
> to queue this for fixes for v7.4 in my opinion.

I applied it with the order flipped, please let me know if there are any
concerns with this.

Thanks,
Danilo

