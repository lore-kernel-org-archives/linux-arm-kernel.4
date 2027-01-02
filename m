Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EABB8606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 18:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0GrF+lh6;
	dkim=pass (2048-bit key, unprotected) header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=uNVEoBfX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LwqfE9Se
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DRFwYmFegVKHlUhAG+FFS8YdkS9zwQhyJs4lGQzrSdY=; b=0GrF+lh62Bwb5m
	U3IunV3z6zBcVltmQZ1kzvloS6mdCHVBy9cOa8WnWrVC9DoPYjfqSMq6j/8DHVjr1xwiyJmx/UeKk
	9yXRoMXzfNiK4uqC4ro9Kre6iA7Lg9O5ERpprOVRWO2JjJum50mCI+7x7u8CiGjKEcXkMKVtz0o0u
	+uFn2MZvhgPETZw2/XdPe58HZxQOaOcsu6UyWrQNU1GZiYlFQROuuzAzvm0eQzhG8wznjyALDxX0m
	js3j9paWCYT4lxV9KfmirhHOBvdJwM1sHfG1+CB4MbwXVQZ0gAmE1jhXJ6KUjheMNRgo8TUYuT/EW
	XKIcrG8CYBr8/1hrh7FQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3gm-00000002nBW-2CpR;
	Sat, 02 Jan 2027 18:18:48 +0000
Received: from fout-a5-smtp.messagingengine.com ([103.168.172.148])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3gj-00000002nB5-1zr2
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 18:18:47 +0000
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfout.phl.internal (Postfix) with ESMTP id 56E8EEC04DA
	for <linux-arm-kernel@lists.infradead.org>; Sat,  2 Jan 2027 13:18:41 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-01.internal (MEProxy); Sat, 02 Jan 2027 13:18:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=astier.eu; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1798913918;
	 x=1799000318; bh=DRFwYmFegVKHlUhAG+FFS8YdkS9zwQhyJs4lGQzrSdY=; b=
	uNVEoBfXMzG+qzMMHEZ8XWBWvyNroWB7q6xAWsCH9EPoKOHCZLUAGpU1uku3dVsH
	skntcibu5hzsiDJACD3+PMVKqmy09F51LG/5omH+GTT1rYMfF98iZPokyJ5TB5nQ
	WfJw4FfTT2KvWqGU2TfjuM5AoeS/8RJlbN7RYHcX4l8uuui+1L/GNXFytwOIlj2l
	WDTo3VKF7V1slHVFJf70bZiFUS392uze2/3Ks1Zmk2hB9wVzVPjAEjtmVcBGbaTK
	wj7h1BPWVCGsLM5R4oHCRrCUE4NC4vXLqjQkV669+5xV9/jrlthL3xar6rxSH+TZ
	6WoFBgO9fWRebOQXs0fuWA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798913918; x=
	1799000318; bh=DRFwYmFegVKHlUhAG+FFS8YdkS9zwQhyJs4lGQzrSdY=; b=L
	wqfE9SemburstnRIFJljxb+htp/LvdXqLtNbpyRHtJIkO78CB2LNGs1adi3Ya4jC
	VILWtlCaQcq9g4Nt8lsWsFu+I3GKyXtdQ0a/CUGlBJqUZVLyDbJefyzLjfrbj/Qk
	54TpWbb/oBldQXXQ/otf7zUmjpNbX/ul58nZ15QgDWCrLSd4hR60HGyBvzjRegrM
	gkqUC8SLPUkRqPvILOKDOHdH+osj3vtROTizMgWKO2NWBXGPYNH1994cFIwLm70d
	yqHBUFqPnp8cT+ivh4mIu/x0z5uaOnTJfgVqrAOxOrBAvbqF9vWOWpdPyB+j8yuO
	wWL+iGoEFg2iwKoKigPsQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=astier.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798913918; d=astier.eu;
	mf=PGFuaXNzZUBhc3RpZXIuZXU+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm1:rsa-sha256:FG8GUBmau0i4BGol0gWhHwZUq01nuv8fyvHUH3jSAWrBzf6
	dLZbIMjKgHHvqtXyprYC07zpVYI11xbpdxyuS+nCQHgAHTw1BQzwzlOaQS0CLCe8
	j9iJZ/6uhll3Cc9yAMpxLWC9PbQU+9G/hL18RsHRUHJyFmHUwi6oizXYI9VQTV8Y
	vtXVw+XUlSwSMdLHBOZxJ5pT+imEnKD6ky6kfk7XQLCsMLrSZcMAZn5RwYpGtwz/
	xHw97ovF6XQMTlMe6WHST7v0OHXLmW4bSyxiC1L5eUa6NocmPTcQCWQqIkZjlTkl
	95icLuhBN1AX4XiD0LMZ/hTielnfRGIdMN7t8Ig==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:LvtwZjmO0lLXSn7jwE6DIIDP27WLrqSBLgtVGvJYU2M=:6Gtke4OerMKF0yGUrHNX/2jxXsaLOAKcpqhpKOjDki0=;
X-ME-Sender: <xms:eT85a17odhNX9brE7R8I6bFeJf8YjPYhfwupZ6d4a6lnZt51KXpYDw>
    <xme:eT85a9s3nLR73knmbJfs70cOfM7dnUVJeUDxg0KbGZf3kFYGrbr5_pNK3ONtSZddd
    FtmhdwLJmjhwpfAQMDnVk9ZYp35-W0gSI94Y6A_7QIi4G9-mlaiJ3eS>
X-ME-Proxy-Cause: dmFkZTEvpMHDKZ5XiyO3H0WCwvK5CY9gvSD/rHt0KJ1kE3atYiZmy6Amg84GNhv6FFKBx0
    graATQC3K7jRPPnpLNAjo7t83X5u9qgWoJtsPqVSL3Dm7wsmVsxihvbVUk/XzejVbiDJwy
    hwpjfeVtEAdELPY9T7h5XrFlpVo21J/MyjjrmvDVApzJBpHfhEpOYbAqIGtOrzspvRMbf+
    1IDG1/XM4NKk8vdq+bjPQZOoesbJkVuekufqSTVdUCYPClFxtZ7QaLN3v766NIKV8Daj70
    oQCABeu1Rk+xakp9h6CqqJxcwG0YzWbIuhl9LY5WeaBKAseZRinTnk4fQ7e4yd7r9oVunp
    bz4VL+ionPom478CrJ8UWtS68HZUfHazc+AjhSSz+Q2l1I8NyPyRv1k5bhR1Z5iWjxCYvi
    5yScftEYAUlpEJs7XzhqboQCuWpBkqEMyglBDLGxh5THxe9QFc3FlnVS/Wcgwxh0fgqTPh
    Bfx6H0iwjHfENRE8Nl3oXucgeVCPJz9mMFLmtZDB6Rb9VlwI9Z35KtPVvZ3kWb0uXHzt0e
    Pw8GBNgh3/u8DqLa2gSE/EjHQ68u8FzL7Mn45qc/RPpNFqbpuBwtvln/DdGfYOMZ0CCaPz
    maZL6MORgun1J2WYndy6u+qO1D7fpcHqwAphpXJNtd82QMfCKtBb+MVgTkPQ
X-ME-Proxy: <xmx:ez85a0pZRdHaw2p9Yw4fGIwG4PY3s0gMMlrYrDQfS-zdyJtWvRnxKA>
    <xmx:ez85a9Ngqxdi_ghBgtvMzLzCyFMbg85L5tnDnutO7m0Jk9M5KJAZeA>
    <xmx:ez85a82gl9A6x1XmFu1hHaytfgwXCYhzApeAinEgRdzLJRbsQglVlA>
    <xmx:ez85a8BakBu3-1mcNb14NKYum_utLvYDLPXBcqJk7xyKTi6GQjaB_A>
    <xmx:fj85a6UIFPZna5ICD5wpSZySkE8GiQF1unsocON6p6kLj5Kpo1Ik1_cV>
Feedback-ID: iccec46d4:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 08292F8009C; Sat,  2 Jan 2027 13:18:33 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A-qpUNCGG4tk
Date: Sat, 02 Jan 2027 19:18:12 +0100
From: "Anisse Astier" <anisse@astier.eu>
To: "Sven Peter" <sven@kernel.org>, "Janne Grunau" <j@jannau.net>,
 "Neal Gompa" <neal@gompa.dev>, "Marcel Holtmann" <marcel@holtmann.org>,
 "Luiz Augusto von Dentz" <luiz.dentz@gmail.com>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-bluetooth@vger.kernel.org
Message-Id: <37bef64a-4483-47d2-b24f-0a684726e1ac@app.fastmail.com>
In-Reply-To: <4120bb28-3eed-4cf1-8947-d8bbf07c855b@kernel.org>
References: <20270102103644.350119-1-anisse@astier.eu>
 <20270102103644.350119-3-anisse@astier.eu>
 <4120bb28-3eed-4cf1-8947-d8bbf07c855b@kernel.org>
Subject: Re: [PATCH 2/2] Bluetooth: hci_bcm4377: add ack mechanism for sleeping
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_101845_859663_6EAAD28D 
X-CRM114-Status: GOOD (  14.79  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On Sat, 2 Jan 2027, at 14:36, Sven Peter wrote:
> On 02.01.27 11:36, Anisse Astier wrote:
>> --- a/drivers/bluetooth/hci_bcm4377.c
>> +++ b/drivers/bluetooth/hci_bcm4377.c
>> @@ -36,6 +36,7 @@ enum bcm4377_chip {
>>   
>>   #define BCM4377_TIMEOUT msecs_to_jiffies(1000)
>>   #define BCM4377_BOOT_TIMEOUT msecs_to_jiffies(5000)
>> +#define BCM4377_SLEEP_TIMEOUT msecs_to_jiffies(200)
>
> Are the 200 msec an educated guess here? IIRC we had to increase the 
> other timeouts for some of the hardware variants compared to M1 because 
> that chip's firmware seems to be much faster for some reason.
> Might be good to test this on the four(?) generations the driver 
> supports and/or bump the timeout a bit just to be sure.

I thought a lot before putting this timeout value. The race happens between
40 and 50 us, and not systematically. The ack interrupt takes 90 to 140us to
arrive.
Initially I thought of using BCM4377_TIMEOUT ; but I didn't know if other
hardware variants supported the ack mechanism, and this patch would then
add a one second timeout on every resume. 200ms seemed more
reasonable, and not a high price to pay on resume. You can also notice that
except the error message (and added latency), hardware not supporting the
doorbell should still work.


>
> Either way,
>
> Reviewed-by: Sven Peter <sven@kernel.org>
>
>
>
> Sven

Thanks for the review!

Anisse

