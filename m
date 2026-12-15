Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B963A606A324
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 07:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G0wGIpys;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmSqEfyz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2vEnH2b430ddfTf2uMxk0jQZ/vzxnrfovRIyHCowLh0=; b=G0wGIpysPDZ80D
	ruJSC/5/UFK0KWUzMJftYcGtR8ftZJz25PDSUQNextISy/PyAUqxA7D+IN6Im8fm7gx/RDf+UqyuG
	7mv4asIGztPHcTN9tFu/YCFaD6BEW+bcQmssFWITPDJXgqWsLEcUQxy/2MXR+9WiktqbQ29RJJWwy
	ld8AWTIFuqbXBOPEdRYQ4Cvzn9ImBP9rhuus3DwZxw/18PTYVxhsZLLDu8s5KialVDdbCeHRchYHs
	GgxRqNSvFOPq7zlN7njUL/et0KrDwSY2JHhfN0TEn5FzjYgUQ6su7Mmt4XEerkU5J1zVg6I0if6PD
	dXDq5hqNXsNXPSzqHWhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMzM-00000009njW-2Rdz;
	Tue, 15 Dec 2026 07:30:20 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMzL-00000009njN-3NrV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 07:30:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 815B54144F;
	Tue, 15 Dec 2026 07:30:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BC0A1F01565;
	Tue, 15 Dec 2026 07:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797319819;
	bh=2vEnH2b430ddfTf2uMxk0jQZ/vzxnrfovRIyHCowLh0=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=fmSqEfyzFq4cVkUNa17xe5WAEIfpiigzWUoDzYz3DbvA9WfOQCeONCM320x65tc1p
	 3Z8JMBSlHW70oHUV3sUYptynlyva6sHx2KeHAeuGYyYbCR/BmvGgWGeiXQ3qQveGVf
	 1LqxKb/s0GS9jz4yHk0kQkXtitYQOTpm1CEJoCW3ScKpyG0NcIOxycMG7JOWlBE+2w
	 mSkMhZBBm5o3JBa5udzjwEwpQ1sW3rZf2kdLyQPFrBfkhIQ2ejN7pW5U3yTuf7HXvJ
	 iZeydDm7eJSYM7Czalx661mD69TpM7Jti+C6nyDcJ3lKqe0C5oqRXCRkynyjt7pHHe
	 NboU6Fq9VQcuQ==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 35AF71980058;
	Tue, 15 Dec 2026 02:30:16 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Tue, 15 Dec 2026 02:30:16 -0500
X-ME-Sender: <xms:hewga_or5j1qtTa2QPqoZXx9NgHZFku7yVt4OfXKPjNpjXwztmxiew>
    <xme:hewga0cpilghZN3KAbAHvkc3EKAeG455O5kOlwe7w43S1zVSwcc1BY0wbIw6hP5wK
    i7bdA4lvHyfXtYQ3iJV5E_XVMj2_dkKIPaGa8WuCrOgcmyftAuBZ1it>
X-ME-Proxy-Cause: dmFkZTGs6ouOAABTukYtajmUZDfh4Z5vE4mZ+8i6J23VIUzdms8Q0aFzLLoMYunPiVFTbP
    L85s36Fe12nRR5tqO7yOynFZ1zyrj6ZQR1FNNCFDtuPLwq0sK86y76BeYp8ktaRl62XY8Q
    y02IcwsafJ5xDSzEOryld+mHVCU71mFkAdo/EhCVN2bXeGbR2xxS6WMvua8S3ix+UWzuJs
    SuxRFq03zLHL7tSTfKji7kOBLl8J648XHj3qNccK5QedHEe5bg4SR5bGh5qlCk0inDdku0
    gTe7gCyOzw7A4MRV072BNifeHOV/PYFzXxTdVY1fUDXGlsl4phfeKQM+n50QUlVN9rkhWc
    +j7Of5Rflt2M6qPQzMa81aA/R9Ed/d6re+pVK3sBj17m0QknVbeNHs3Am7eVE/HxrxKwz8
    +jCtiqDOAb7DZFQmMGSSztkQddR1vPB6oUNJtngg0HiIlMAFdMgilJCqyJyeC+0KenmsyD
    skCYLgqiZQT00/MtKa58PnlxaoUgb9HX6eB8JW0fAWu67T1MXDXeqqfjjIU1b/uQgBN2Wt
    0PF9YshNzMDAvM9xjP+Yzh+bEBEMp9mBNsZDrtbyMqra0njBq5XaELY077GBEHWiJ3FnUL
    0fvXso4PopHQwDQq7eP6t0EzAR/gxDwlYmk2snkj0BwWBHAhYQBkNWEOOGiA
X-ME-Proxy: <xmx:iOwgazxe5-wPu709WxQNm2NDVxt8wfiDrMlmnDYGGGO1vXi-uN-lQw>
    <xmx:iOwga8OFteAM5MYm0S2nezIMuJ73QZpaj35jeb1nIMJtl8QHJ3v6fw>
    <xmx:iOwga9or6AvApyVKrE0fu3wuX9vL5XspX_9qcJpFi45VHolmO7299A>
    <xmx:iOwga79Rus8NIuyGROgJZwMzIhzTWlnFsiixBVJq7J0uKuIaHCezcw>
    <xmx:iOwga70K0I_pu_aAhMdu7PqmIY64xed7wb6TTkNn-1BngGXTxbIvEgen>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id EEF10F8009A; Tue, 15 Dec 2026 02:30:12 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 08:29:52 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Josh Poimboeuf" <jpoimboe@kernel.org>, "Will Deacon" <will@kernel.org>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org,
 live-patching@vger.kernel.org, "Peter Zijlstra" <peterz@infradead.org>,
 "Joe Lawrence" <joe.lawrence@redhat.com>, "Song Liu" <song@kernel.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>,
 linux-arm-kernel@lists.infradead.org, "Mark Rutland" <mark.rutland@arm.com>,
 "Nathan Chancellor" <nathan@kernel.org>, "Nicolas Schier" <nsc@kernel.org>,
 "Herbert Xu" <herbert@gondor.apana.org.au>,
 "Miroslav Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>
Message-Id: <b332dfb0-3280-4b8c-8fb3-0524a483a769@app.fastmail.com>
In-Reply-To: <ayBktu4oEAfNciYw@jpoimboe>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <ax_LyYftvekbzc5t@willie-the-truck> <ayBktu4oEAfNciYw@jpoimboe>
Subject: Re: [PATCH v5 00/22] objtool/klp: Port klp-build to arm64
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 14 Dec 2026, at 22:53, Josh Poimboeuf wrote:
> On Mon, Dec 14, 2026 at 10:58:17AM +0000, Will Deacon wrote:
>> On Sun, Dec 13, 2026 at 11:27:52PM -0800, Josh Poimboeuf wrote:
>> > This is basically just a rebase of v4.  I hope to merge this set soon if
>> > there are no objections.
>> 
>> No, that's not how this works. Lack of objections just means nobody has
>> had a chance to look at this, or they don't care enough to review it
>> ahead of everything else.
>> 
>> The most likely reviewer for this would be Ard, but you didn't even cc
>> him.
>> 
>> The arm64 stuff needs to be reviewed before it gets merged, at which
>> point it will go via the arm64 tree.
>
> Ok, I'll split the series up and post the arm64 stuff separately as a
> prereq, copying Ard.
>

Since we seem to have reliable mapping symbols and a fixed instruction
length, could we omit decode_file() on arm64, and just go over the $x
regions 4 bytes at a time, and look for branch opcodes specifically?
I don't think klp needs more from objtool than that, right?

Having to add annotations to the code and restrict what we can do in
assembler just to keep decode_file() happy is something I'd prefer
to avoid introducing on arm64 if we can.






