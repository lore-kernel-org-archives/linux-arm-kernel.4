Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04AE1606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 22:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R2ILN7UX;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZL/v1TtI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7TkCL2Fp/TbYHA73/aPIR9cIr8rstoZLLkto75tSJMk=; b=R2ILN7UXjBHdmx
	JoFr+LpC0/2hVPFqOxXukGgN67kH0nW8g9nsKjZtFd20pfLfyiVoRM4N/jfr88+ylNISD/QXXEWsh
	1M0VnFNdcQykWT3sFCoi4QajroBeqJ1hprD3ZHmCBgkwBSqyL7NQe03trUkIPtlV5+RmjNrukto+0
	W+HDM+ruet7pj4tlaKo4nhY3+TmRDrzzZyWWdisg13Wxn42K/GgOF/pX1qccvB/uXYxL1WVVYk735
	8hCpUnMusJwvrRj+BpHWj5J6xJEWARpw8v4nPPhcIaH1L9bA5tqCnssOC6xZbc7kQniN3lM3DH24b
	rwSihSyyOFfCIuD95MjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xegan-00000003jsY-2z6B;
	Fri, 18 Dec 2026 22:38:25 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xegak-00000003jrG-48T0
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 22:38:24 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c50aaad19fbso287717566b.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 14:38:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797633501; cv=none;
        d=google.com; s=arc-20260327;
        b=BgwiKLRpPuoAqlef6SlfA9YnIoiohihPeMYiA3BWwMkIf01u2gWbE7b/EjWHkc4WGY
         ebjiRAO5BPlQuXk+hJ9CdUy7dHRNmP/fmcRsq00APhqfwSlJ6KxoL9lAGhnqI7J3sSYD
         MN740BLDW6Jrv1u8R1t6kvXuvzgwZr1HSAVXqtvaYPGwY4SLwWyCIFNZJ+G9EAjeeKZv
         1cF7HAs+8u8fRjSpT+igwqWYqj+jlwMBQa7fpfDgXP+dL6uJ3VznvTvz/T4YnSIqJe+H
         RacnTofbQxc5T/n4gobIFOsCWGtnLZXLskQAInkQOy6xw3ySdLoqgB6DFcPc+16fxN+l
         fuUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7TkCL2Fp/TbYHA73/aPIR9cIr8rstoZLLkto75tSJMk=;
        fh=RR82+VwF0Zou/OePMwNV+4s6k2Xr5Lz7nxdp6a1jiAk=;
        b=jZXaB/F1Ut3Dv7fDUiGCjdcA9InukHICWBM25H7C7TABUBFV02y7WjGOC1uMxi9n0o
         qLULfuxXKfj6Q2rWAKL7toXEGCsWIRiAWt1haxLvGbF+n586QNYaC+tqOoC3XmQnZZkF
         EzVujKg6xhzOV0dVaSBcORcIoZOGqd7/IstEsSEJjAcn533NoNBW08s0HEJI2+FMAR1q
         PHxi4c4+iSTASE0bXXFE0fDO/1Iu1bG3JyvnTz+xk7CtMPCpe1nZAcOkn3SzphBkGX4v
         tyDx+qVZjZFlQOyVTzmxCoz1i55MKr9ocxxpVNzvLhQuLcXdB15gYH7nqZbix8jlG395
         p3yg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797633501; x=1798238301; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7TkCL2Fp/TbYHA73/aPIR9cIr8rstoZLLkto75tSJMk=;
        b=ZL/v1TtIzsUAxzJbEAiW11srkTjy7dajFSMwSR2jHuw2ZrRiosGpRN0N9If3tqB99q
         LXKnbu0XMETgX4eSdhYBkfJyMBOqt0T+aga2Wtbrapz1Ztvs4e7mZkWzyNwvcLLy+jMd
         4+1hIEDSA/Hyl9yghXFfiq7WCwCiouNJc27cNdF+OdNp1IH3DA4tp7SygZQQqEeu5dty
         l68jkWAlo31JVmjfG6ritqDsweio1/sILxLpAgQ14AU9cPXE1Rj3+yH/7Ya9dLkEdK9A
         nfbHIZ9xpslXZCHSEAW9ybiAlBJ0j9RzMhlSMCBPvZBPjwkkzTrVlQweJLLo3qtDOxJd
         BYSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797633501; x=1798238301;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7TkCL2Fp/TbYHA73/aPIR9cIr8rstoZLLkto75tSJMk=;
        b=oAfAdwEHHlYJLfxZgwVH+CXLSmgEh0Jtqk/htBfwfQYSYrrtO1FKeiNS0FKmy3uwJl
         Wywskb6SwmTX4SrwAcDg0X8Ch6QVjexIpgtJ7rYosahd91NPaZkXHXSFYAPWov90nfpK
         2KIMaEpyrTrBeNleWJjcxVPt37S0Y0zfRcVSK+PrlhRfVgTE6TKO+ihshtqttMq/hA8m
         MwpTiSjdDYyt0wkTt5v67875rHNdvQkDotTqc/VemdqB32kYoGYrMYhl+Z1Uu2s538ip
         BzXjPKARwEtpmnEBByZAwMJ23/zJuyxSSFUcOMfkWO/2VTmI8PHWLTk1yKlu2rxn9spZ
         UxMg==
X-Forwarded-Encrypted: i=1; AL+hErGfAtqkLbOUyAvC3kcMYZxHJeiBUCNVUYNbKp28jqq1kVMQiOQiInedG2H2po63o/iVojfWi4gizDfmFNjvb3j+@lists.infradead.org
X-Gm-Message-State: AB4q+uGS9jYpwhBeX1aw2irE6rPauaxDYIWnrPqVVURn8NxzD8dwhpjp
	qO0S5WsV1Tij8JTdh+5RhBwwiCNkgVOIAD0svp16GfjZH1FXaoh7xaUl1LN/W9GE4DstNSNguUi
	h/Sr49W6c7Q4Zq645NQ34wcuoRNPNBvHCyMJ1wrZG
X-Gm-Gg: AZFdTZdZX2EcoOvXqkux+NSiBvNJAPsYNfQtZGeQhUQWP9x5C1DjoI0tJ5cTvB1md9l
	Vt90kSKH0hp0U065edJlm5l6RoPAhVLW65QJ3iAb/WxnK8c/L0a/fhmHC6z6npQ3tUeRFfqo9Gr
	BmNRSIM3l1YRYS7AegksKCpBJYzLGLn0JZT/DAzzXm/+NPpxexSmW6TT69zLIyCizV8oriO8PKR
	+M8mLgGgLDOtfCGwwE5ZwYuCcqKj4mgeOKswArcW70UaXGfH7gSSySwEuFQDbKnjtAC3SG2ImyG
	/ryBn7tA4RD91lHx6lW0/CvR6TcFr1rOIcj9jHyNs7tPUIHCoGXixlQcqD2l0wZ1OSEIw0pMez2
	822Xqb5ifcZ9ai++ly6mpHHIeFmPgJJAb0u270no3v0/a079/xBcAb6jNkSPsePlkHoLbvwyqW9
	TFi2WSqecEVP0p
X-Received: by 2002:a17:907:2d87:b0:c52:bd88:642d with SMTP id
 a640c23a62f3a-c56bfb6d85fmr291381666b.22.1797633500459; Fri, 18 Dec 2026
 14:38:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218202953.3275-11-gsmecher@t0.technology>
 <20261218202953.3275-17-gsmecher@t0.technology> <CALuQH+WiGZtmxGAJfgr7duP9QFwOq1wDYZnmXUfzsH0VM7j0mA@mail.gmail.com>
 <2ec54eb0-c01f-4ee9-810e-99cd4ee3eb4d@t0.technology>
In-Reply-To: <2ec54eb0-c01f-4ee9-810e-99cd4ee3eb4d@t0.technology>
From: Joshua Washington <joshwash@google.com>
Date: Fri, 18 Dec 2026 14:38:08 -0800
X-Gm-Features: Aa3M54p6g9ZKUF1CdR8Q0ygWBUIW7eA_H8ATJyLv1tuP87dJonVE7QMAqatzpyE
Message-ID: <CALuQH+XfxgszxL6DtGekQtCace0cs=HamAEKLo4TixjxMQoETg@mail.gmail.com>
Subject: Re: [PATCH net v3 6/9] gve: free the frame copy when XSK zero-copy
 XDP_TX fails
To: Graeme Smecher <gsmecher@t0.technology>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Magnus Karlsson <magnus.karlsson@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, 
	Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org, 
	Harshitha Ramamurthy <hramamurthy@google.com>, Gerhard Engleder <gerhard@engleder-embedded.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Dima Ruinskiy <dima.ruinskiy@intel.com>, 
	Jacob Keller <jacob.e.keller@intel.com>, Jeroen de Borst <jeroendb@google.com>, 
	Kurt Kanzenbach <kurt@linutronix.de>, Praveen Kaligineedi <pkaligineedi@google.com>, 
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>, MD Danish Anwar <danishanwar@ti.com>, 
	Roger Quadros <rogerq@kernel.org>, Meghana Malladi <m-malladi@ti.com>, David Carlier <devnexen@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Ankit Garg <nktgrg@google.com>, Jordan Rhee <jordanrhee@google.com>, 
	Philippe Schenker <philippe.schenker@impulsing.ch>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_143823_078494_FAEAA642 
X-CRM114-Status: GOOD (  23.51  )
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
X-Spam-Status: No, score=-24.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 1:22=E2=80=AFPM Graeme Smecher <gsmecher@t0.technol=
ogy> wrote:
>
> Hi Joshua,
>
> On 2026-12-18 13:40, Joshua Washington wrote:
> > On Fri, Dec 18, 2026 at 12:30=E2=80=AFPM Graeme Smecher <gsmecher@t0.te=
chnology> wrote:
> >>
> >> xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new pa=
ge
> >> and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
> >> copy is leaked. Free it.
> >>
> >> Compile-tested only.
> >>
> >> Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path =
for AF_XDP zero-copy")
> >> Cc: stable@vger.kernel.org
> >> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
> >> ---
> >>   drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 ++++
> >>   1 file changed, 4 insertions(+)
> >>
> >> diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/ne=
t/ethernet/google/gve/gve_rx_dqo.c
> >> index b4dbfb1ba39b0..d40aa660325ea 100644
> >> --- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> >> +++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> >> @@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, =
struct gve_rx_ring *rx,
> >>          err =3D gve_xdp_xmit_one_dqo(priv, tx, xdpf);
> >>          spin_unlock(&tx->dqo_tx.xdp_lock);
> >>
> >> +       /* With zero-copy, xdpf is a copy: free it */
> >> +       if (unlikely(err) && xdpf->mem_type =3D=3D MEM_TYPE_PAGE_ORDER=
0)
> >
> > I think using the mem type here is a bit fragile. It is mostly
> > coincidence that DQ RDA uses MEM_TYPE_PAGE_POOL in the XDP_TX path
> > when XSK ZC is disabled. I see that using `rx->xsk_pool` directly has
> > its own problems, as pointed out by Sashiko in v1. I have some fixes
> > prepared for those synchronization issues, but for the time being,
> > perhaps a bool (e.g., is_zc) passed to gve_xdp_tx_dqo would be a bit
> > cleaner?
>
> You're right. tsnep already does this, and both gve and icssg should do
> the same. I'll switch over in v4. Are your synchronization fixes coming
> soon (and should I wait for them?)

Yes, the synchronization fixes are coming soon (there are actually two
series of GVE XDP fixes in the works), but you shouldn't wait for
them. Since this is already out for review and is touching some of the
same code, I'm waiting for it to be merged before sending anything up.

-- Josh

>
> best,
> Graeme

